import CryptoKit
import Foundation
import Security

nonisolated enum FarslopeCloudError: LocalizedError {
    case previousServer, code, keychain, missing, deleted, conflict, damaged, size, busy, unavailable

    var errorDescription: String? {
        switch self {
        case .previousServer: "This plan used a different server. Save your old recovery code and disconnect before creating a new cloud copy."
        case .code: "Check the recovery code. Include the FS1- prefix."
        case .keychain: "The recovery key is unavailable. Unlock your device or reconnect using your saved code."
        case .missing: "No plan was found. Check your recovery code."
        case .deleted: "This cloud plan was deleted. Disconnect to keep working with your local copy."
        case .conflict: "The cloud copy changed. Sync again before choosing which plan to keep."
        case .damaged: "The server response could not be verified. Your local plan is unchanged."
        case .size: "The encrypted plan exceeds 1 MiB. Reduce the size of your plan to sync."
        case .busy: "The server is busy. Please try again in a minute."
        case .unavailable: "Couldn’t reach the sync service. Check your internet connection."
        }
    }

    var retryDelay: Int? {
        switch self {
        case .busy: 60
        case .unavailable: 5
        default: nil
        }
    }
}

nonisolated enum FarslopeServer {
    #if FARSLOPE_SYNC_TEST && os(macOS)
    static let origin = URL(string: "http://127.0.0.1:8888")!
    #else
    static let origin = URL(string: "https://architect.wealtharchitectapp.com")!
    #endif
}

nonisolated protocol FarslopeKeyStorage: Sendable {
    func save(_ data: Data, id: UUID) throws
    func load(id: UUID) throws -> Data
    func remove(id: UUID) throws
}

nonisolated struct FarslopeKeychain: FarslopeKeyStorage {
    private func attributes(_ id: UUID) -> [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: "Farslope.encrypted-plan.v1",
         kSecAttrAccount as String: id.uuidString,
         kSecAttrSynchronizable as String: false]
    }

    func save(_ data: Data, id: UUID) throws {
        var item = attributes(id)
        item[kSecValueData as String] = data
        item[kSecAttrAccessible as String] = kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        guard SecItemAdd(item as CFDictionary, nil) == errSecSuccess else { throw FarslopeCloudError.keychain }
    }

    func load(id: UUID) throws -> Data {
        var query = attributes(id)
        query[kSecReturnData as String] = true
        var item: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
              let data = item as? Data, data.count == 32 else { throw FarslopeCloudError.keychain }
        return data
    }

    func remove(id: UUID) throws {
        let status = SecItemDelete(attributes(id) as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else { throw FarslopeCloudError.keychain }
    }
}

nonisolated struct FarslopeConnection: Codable, Sendable {
    let origin: URL
    var isCurrentServer: Bool { origin == FarslopeServer.origin }
    var keyID = UUID()
    var revision: String?
    var pending = true
    var deletionRequested = false
    var lastSync: Date?
}

nonisolated struct FarslopeRemotePlan: Sendable {
    let revision: String
    let data: Data
}

private nonisolated final class FarslopeNoRedirect: NSObject, URLSessionTaskDelegate {
    func urlSession(_ session: URLSession, task: URLSessionTask,
                    willPerformHTTPRedirection response: HTTPURLResponse, newRequest request: URLRequest,
                    completionHandler: @escaping @Sendable (URLRequest?) -> Void) {
        completionHandler(nil)
    }
}

actor FarslopeCloudClient {
    private let keys: any FarslopeKeyStorage
    private let session: URLSession
    private let header = Data("FSL1".utf8)
    private let byteLimit = 1_048_576
    private var healthCheck: Task<Void, Error>?

    init(keys: any FarslopeKeyStorage = FarslopeKeychain()) {
        self.keys = keys
        let config = URLSessionConfiguration.ephemeral
        config.urlCache = nil
        config.httpShouldSetCookies = false
        config.urlCredentialStorage = nil
        config.timeoutIntervalForRequest = 15
        config.timeoutIntervalForResource = 30
        session = URLSession(configuration: config, delegate: FarslopeNoRedirect(), delegateQueue: nil)
    }

    deinit { session.invalidateAndCancel() }

    private func hex(_ bytes: some Sequence<UInt8>) -> String {
        bytes.map { String(format: "%02x", $0) }.joined()
    }

    private func derive(_ secret: Data, purpose: String) -> SymmetricKey {
        HKDF<SHA256>.deriveKey(inputKeyMaterial: SymmetricKey(data: secret),
                               salt: Data("Farslope.v1".utf8), info: Data(purpose.utf8), outputByteCount: 32)
    }

    private func request(for link: FarslopeConnection, secret: Data, method: String) throws -> URLRequest {
        guard link.isCurrentServer else { throw FarslopeCloudError.previousServer }
        let origin = FarslopeServer.origin
        let token = derive(secret, purpose: "access:" + origin.absoluteString).withUnsafeBytes { hex($0) }
        let creating = method == "PUT" && link.revision == nil
        var request = URLRequest(url: origin.appending(path: creating ? "api/v1/plan/new" : "api/v1/plan"))
        request.httpMethod = method
        request.setValue("Bearer " + token, forHTTPHeaderField: "Authorization")
        return request
    }

    private func send(_ request: URLRequest, success: Set<Int> = [200], limit: Int = 4096) async throws -> (Data, HTTPURLResponse) {
        let (bytes, response) = try await session.bytes(for: request)
        guard let http = response as? HTTPURLResponse else { throw FarslopeCloudError.unavailable }
        guard success.contains(http.statusCode) else {
            bytes.task.cancel()
            switch http.statusCode {
            case 404: throw FarslopeCloudError.missing
            case 409, 412: throw FarslopeCloudError.conflict
            case 410: throw FarslopeCloudError.deleted
            case 413: throw FarslopeCloudError.size
            case 429: throw FarslopeCloudError.busy
            case 500...599, 408: throw FarslopeCloudError.unavailable
            default: throw FarslopeCloudError.damaged
            }
        }
        var data = Data()
        guard response.expectedContentLength <= limit else {
            bytes.task.cancel()
            throw FarslopeCloudError.damaged
        }
        for try await byte in bytes {
            guard data.count < limit else {
                bytes.task.cancel()
                throw FarslopeCloudError.damaged
            }
            data.append(byte)
        }
        return (data, http)
    }

    func verifyService() async throws {
        if let healthCheck { return try await healthCheck.value }
        let check = Task { try await self.checkHealth() }
        healthCheck = check
        do {
            try await check.value
        } catch {
            healthCheck = nil
            throw error
        }
    }

    private func checkHealth() async throws {
        struct Health: Decodable { let service: String; let version: Int }
        let healthURL = FarslopeServer.origin.appending(path: "api/v1/health")
        let data: Data
        do {
            data = try await send(URLRequest(url: healthURL)).0
        } catch FarslopeCloudError.missing {
            throw FarslopeCloudError.unavailable
        }
        guard let health = try? JSONDecoder().decode(Health.self, from: data),
              health.service == "farslope", health.version == 1 else { throw FarslopeCloudError.damaged }
    }

    func prepare(recoveryCode: String?) async throws -> (FarslopeConnection, FarslopeRemotePlan?) {
        try await verifyService()
        let link = FarslopeConnection(origin: FarslopeServer.origin)
        let secret: Data
        var remote: FarslopeRemotePlan?
        if let recoveryCode {
            let code = recoveryCode.trimmingCharacters(in: .whitespacesAndNewlines)
            guard code.hasPrefix("FS1-"), code.utf8.count == 47,
                  let decoded = Data(base64Encoded: String(code.dropFirst(4))
                    .replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/") + "="),
                  decoded.count == 32 else { throw FarslopeCloudError.code }
            secret = decoded
            remote = try await download(link, secret: secret)
            guard remote != nil else { throw FarslopeCloudError.damaged }
        } else {
            secret = SymmetricKey(size: .bits256).withUnsafeBytes { Data($0) }
        }
        try keys.save(secret, id: link.keyID)
        return (link, remote)
    }

    func recoveryCode(_ link: FarslopeConnection) throws -> String {
        let secret = try keys.load(id: link.keyID)
        return "FS1-" + secret.base64EncodedString().replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: "=", with: "")
    }

    func forget(_ link: FarslopeConnection) throws {
        try keys.remove(id: link.keyID)
    }

    func download(_ link: FarslopeConnection, secret: Data? = nil, ifChanged: Bool = false) async throws -> FarslopeRemotePlan? {
        let secret = try secret ?? keys.load(id: link.keyID)
        var request = try request(for: link, secret: secret, method: "GET")
        if ifChanged { request.setValue(link.revision, forHTTPHeaderField: "X-Farslope-Known") }
        let (data, http) = try await send(request, success: [200, 204], limit: byteLimit)
        if http.statusCode == 204 {
            guard ifChanged, let known = link.revision,
                  http.value(forHTTPHeaderField: "X-Farslope-Revision") == known else { throw FarslopeCloudError.damaged }
            return nil
        }
        let revision = hex(SHA256.hash(data: data))
        guard http.mimeType == "application/octet-stream", data.starts(with: header),
              http.value(forHTTPHeaderField: "X-Farslope-Revision") == revision,
              let box = try? AES.GCM.SealedBox(combined: data.dropFirst(header.count)),
              let plaintext = try? AES.GCM.open(box, using: derive(secret, purpose: "plan"), authenticating: header)
        else { throw FarslopeCloudError.damaged }
        return FarslopeRemotePlan(revision: revision, data: plaintext)
    }

    func upload(_ plan: Data, to link: FarslopeConnection) async throws -> String {
        struct Receipt: Decodable { let revision: String }
        guard plan.count + 32 <= byteLimit else { throw FarslopeCloudError.size }
        let secret = try keys.load(id: link.keyID)
        var request = try request(for: link, secret: secret, method: "PUT")
        request.setValue("application/octet-stream", forHTTPHeaderField: "Content-Type")
        request.setValue(link.revision ?? "new", forHTTPHeaderField: "X-Farslope-Base")
        let box = try AES.GCM.seal(plan, using: derive(secret, purpose: "plan"), authenticating: header)
        guard let combined = box.combined else { throw FarslopeCloudError.damaged }
        let body = header + combined
        request.httpBody = body
        let (data, _) = try await send(request)
        guard let receipt = try? JSONDecoder().decode(Receipt.self, from: data),
              receipt.revision == hex(SHA256.hash(data: body)) else { throw FarslopeCloudError.damaged }
        return receipt.revision
    }

    func delete(_ link: FarslopeConnection) async throws {
        guard let revision = link.revision else { throw FarslopeCloudError.conflict }
        var request = try request(for: link, secret: keys.load(id: link.keyID), method: "DELETE")
        request.setValue(revision, forHTTPHeaderField: "X-Farslope-Base")
        _ = try await send(request, success: [204])
    }
}
