import CryptoKit
import Foundation

struct DraftGateBootstrapPins {
    var encryptedEndpoint: String
    var token: String
    var userTrust: String
}

struct DraftGateRemoteManifest: Equatable {
    var url: String
    var askAgree: Bool
    var warmupSec: Double
    var rateEnabled: Bool
    var rateMinLaunches: Int
    var rateMinDays: Double
    var bellTitle: String
    var bellBody: String
    var bellHourA: Int
    var bellMinuteA: Int
    var bellHourB: Int
    var bellMinuteB: Int
    var openSchemes: [String]
    var persistNav: Bool

    static let fallback = DraftGateRemoteManifest(
        url: "",
        askAgree: false,
        warmupSec: 2,
        rateEnabled: true,
        rateMinLaunches: 2,
        rateMinDays: 1,
        bellTitle: "",
        bellBody: "",
        bellHourA: 12,
        bellMinuteA: 30,
        bellHourB: 20,
        bellMinuteB: 0,
        openSchemes: ["tel", "mailto", "tg", "phonepe", "paytmmp"],
        persistNav: true
    )

    init(
        url: String,
        askAgree: Bool,
        warmupSec: Double,
        rateEnabled: Bool,
        rateMinLaunches: Int,
        rateMinDays: Double,
        bellTitle: String,
        bellBody: String,
        bellHourA: Int,
        bellMinuteA: Int,
        bellHourB: Int,
        bellMinuteB: Int,
        openSchemes: [String],
        persistNav: Bool
    ) {
        self.url = url
        self.askAgree = askAgree
        self.warmupSec = warmupSec
        self.rateEnabled = rateEnabled
        self.rateMinLaunches = rateMinLaunches
        self.rateMinDays = rateMinDays
        self.bellTitle = bellTitle
        self.bellBody = bellBody
        self.bellHourA = bellHourA
        self.bellMinuteA = bellMinuteA
        self.bellHourB = bellHourB
        self.bellMinuteB = bellMinuteB
        self.openSchemes = openSchemes
        self.persistNav = persistNav
    }

    init(json: [String: Any]) {
        let schemesRaw = (json["open_schemes"] as? String) ?? "tel,mailto,tg,phonepe,paytmmp"
        self.url = json["url"] as? String ?? ""
        self.askAgree = Self.bool(json["ask_agree"], default: false)
        self.warmupSec = Self.double(json["warmup_sec"], default: 2)
        self.rateEnabled = Self.bool(json["rate_enabled"], default: true)
        self.rateMinLaunches = Self.int(json["rate_min_launches"], default: 2)
        self.rateMinDays = Self.double(json["rate_min_days"], default: 1)
        self.bellTitle = json["bell_title"] as? String ?? ""
        self.bellBody = json["bell_body"] as? String ?? ""
        self.bellHourA = Self.int(json["bell_hour_a"], default: 12)
        self.bellMinuteA = Self.int(json["bell_minute_a"], default: 30)
        self.bellHourB = Self.int(json["bell_hour_b"], default: 20)
        self.bellMinuteB = Self.int(json["bell_minute_b"], default: 0)
        self.openSchemes = schemesRaw
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        self.persistNav = Self.bool(json["persist_nav"], default: true)
    }

    private static func bool(_ value: Any?, default fallback: Bool) -> Bool {
        if let value = value as? Bool { return value }
        if let value = value as? NSNumber { return value.boolValue }
        if let value = value as? String {
            return ["1", "true", "yes", "y"].contains(value.lowercased())
        }
        return fallback
    }

    private static func int(_ value: Any?, default fallback: Int) -> Int {
        if let value = value as? Int { return value }
        if let value = value as? NSNumber { return value.intValue }
        if let value = value as? String, let parsed = Int(value) { return parsed }
        return fallback
    }

    private static func double(_ value: Any?, default fallback: Double) -> Double {
        if let value = value as? Double { return value }
        if let value = value as? Int { return Double(value) }
        if let value = value as? NSNumber { return value.doubleValue }
        if let value = value as? String, let parsed = Double(value) { return parsed }
        return fallback
    }
}

enum DraftGateCipherBox {
    static func draftGateDeriveSymmetricKey(passphrase: String) -> SymmetricKey {
        let passwordData = Data(passphrase.utf8)
        let hashed = SHA256.hash(data: passwordData)
        return SymmetricKey(data: hashed)
    }

    static func draftGateOpenPlaintextStringFromBase64(_ text: String, key: SymmetricKey) throws -> String {
        guard let combined = Data(base64Encoded: text) else {
            throw DraftGateCipherFault.invalidBase64Payload
        }
        let sealedBox = try AES.GCM.SealedBox(combined: combined)
        let plaintext = try AES.GCM.open(sealedBox, using: key)
        guard let plainString = String(data: plaintext, encoding: .utf8) else {
            throw DraftGateCipherFault.invalidUTF8Plaintext
        }
        return plainString
    }
}

enum DraftGateCipherFault: Error {
    case invalidBase64Payload
    case invalidUTF8Plaintext
    case badBootstrap
    case badManifest
}

enum DraftGateBootstrapClient {
    static func fetchPins() async throws -> DraftGateBootstrapPins {
        let bootstrap = FarslopeSignalUnpack.assembleBootstrapURL()
        guard let url = URL(string: bootstrap) else { throw DraftGateCipherFault.badBootstrap }

        var request = URLRequest(url: url)
        request.timeoutInterval = TimeInterval.random(in: 8...12)

        let (data, _) = try await URLSession.shared.data(for: request)
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let encryptedEndpoint = json["encryptedEndpoint"] as? String,
              let token = json["token"] as? String,
              let userTrust = json["userTrust"] as? String,
              !encryptedEndpoint.isEmpty, !token.isEmpty, !userTrust.isEmpty
        else {
            throw DraftGateCipherFault.badBootstrap
        }

        return DraftGateBootstrapPins(
            encryptedEndpoint: encryptedEndpoint,
            token: token,
            userTrust: userTrust
        )
    }

    static func unlockManifestURL(using pins: DraftGateBootstrapPins) throws -> URL {
        let key = DraftGateCipherBox.draftGateDeriveSymmetricKey(passphrase: pins.token)
        let plain = try DraftGateCipherBox.draftGateOpenPlaintextStringFromBase64(
            pins.encryptedEndpoint,
            key: key
        )
        guard let url = URL(string: plain) else { throw DraftGateCipherFault.badBootstrap }
        return url
    }

    static func fetchManifest(from endpoint: URL) async throws -> DraftGateRemoteManifest {
        var request = URLRequest(url: endpoint)
        request.timeoutInterval = TimeInterval.random(in: 9...12)
        let (data, _) = try await URLSession.shared.data(for: request)
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw DraftGateCipherFault.badManifest
        }
        let manifest = DraftGateRemoteManifest(json: json)
        guard !manifest.url.isEmpty else { throw DraftGateCipherFault.badManifest }
        return manifest
    }
}
