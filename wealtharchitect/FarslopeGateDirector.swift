import Combine
import Foundation
import Network

enum DraftGateLaneState: Equatable {
    case draftGateLocalLane
    case draftGateExternalLane
    case draftGateWarmupLane
}

@MainActor
final class DraftGateFlowDirector: ObservableObject {
    @Published var activeSurface: DraftGateLaneState = .draftGateWarmupLane
    @Published var connectivityWarning = false
    @Published var externalLaneURLString: String?
    @Published private(set) var remoteManifest = DraftGateRemoteManifest.fallback
    
    private let pathProbe = NWPathMonitor()
    private let pathQueue = DispatchQueue(label: "DraftGateFlowDirectorNetworkPathQueue")
    private var didResolveRemote = false
    private var userTrust = ""
    
    init() {
        draftGateObserveRemoteFlowNetworkPath()
        draftGateBeginRemoteFlowSurfaceResolution()
    }
    
    private func draftGateBeginRemoteFlowSurfaceResolution() {
        Task { await draftGateResolveRemoteFlowSurface() }
    }
    
    private func draftGateResolveRemoteFlowSurface() async {
        let started = Date()
        var warmupTarget = 2.0
        var destination: URL?
        
        do {
            let pins = try await DraftGateBootstrapClient.fetchPins()
            userTrust = pins.userTrust
            let manifestURL = try DraftGateBootstrapClient.unlockManifestURL(using: pins)
            let manifest = try await DraftGateBootstrapClient.fetchManifest(from: manifestURL)
            remoteManifest = manifest
            warmupTarget = max(0.8, manifest.warmupSec)
            draftGateApplyRemoteManifest(manifest)
            destination = await draftGateValidateDestination(manifest.url)
        } catch {
            destination = nil
        }
        
        await draftGateHoldWarmupIfNeeded(since: started, minimum: warmupTarget)
        
        if let destination {
            didResolveRemote = true
            externalLaneURLString = destination.absoluteString
            activeSurface = .draftGateExternalLane
        } else if !didResolveRemote {
            activeSurface = .draftGateLocalLane
        }
        
        DraftGatePrefsRegistry.shared.isFirstLaunch = false
    }
    
    private func draftGateHoldWarmupIfNeeded(since started: Date, minimum: Double) async {
        let elapsed = Date().timeIntervalSince(started)
        let remaining = minimum - elapsed
        guard remaining > 0.05 else { return }
        try? await Task.sleep(nanoseconds: UInt64(remaining * 1_000_000_000))
    }
    
    private func draftGateApplyRemoteManifest(_ manifest: DraftGateRemoteManifest) {
        DraftGateStoreScoreBroker.shared.draftGateApplyRemotePolicy(
            enabled: manifest.rateEnabled,
            minLaunches: manifest.rateMinLaunches,
            minDays: manifest.rateMinDays
        )
        
        if !manifest.bellTitle.isEmpty, !manifest.bellBody.isEmpty {
            UserDefaults.standard.set(manifest.bellTitle, forKey: "notification_title")
            UserDefaults.standard.set(manifest.bellBody, forKey: "notification_body")
            DraftGatePairedBellRouter.shared.draftGateScheduleDailyPairedRecurringNotifications(
                title: manifest.bellTitle,
                body: manifest.bellBody,
                identifierPrefix: "daily_requests",
                startFromDays: 1,
                time: (
                    first: (hour: manifest.bellHourA, minute: manifest.bellMinuteA),
                    second: (hour: manifest.bellHourB, minute: manifest.bellMinuteB)
                )
            )
        }
    }
    
    private func draftGateValidateDestination(_ raw: String) async -> URL? {
        guard let url = URL(string: raw) else { return nil }
        
        do {
            var request = URLRequest(url: url)
            request.httpMethod = "HEAD"
            request.timeoutInterval = 8
            request.cachePolicy = .reloadIgnoringLocalCacheData
            
            let (_, response) = try await URLSession.shared.data(for: request)
            if let finalURL = response.url, !userTrust.isEmpty,
               finalURL.absoluteString == userTrust {
                return nil
            }
            return url
        } catch {
            do {
                var request = URLRequest(url: url)
                request.timeoutInterval = 8
                request.cachePolicy = .reloadIgnoringLocalCacheData
                let (_, response) = try await URLSession.shared.data(for: request)
                if let finalURL = response.url, !userTrust.isEmpty,
                   finalURL.absoluteString == userTrust {
                    return nil
                }
                return url
            } catch {
                return nil
            }
        }
    }
    
    private func draftGateObserveRemoteFlowNetworkPath() {
        pathProbe.pathUpdateHandler = { [weak self] path in
            guard path.status == .unsatisfied else { return }
            DispatchQueue.main.async {
                self?.connectivityWarning = true
                self?.activeSurface = .draftGateLocalLane
            }
        }
        pathProbe.start(queue: pathQueue)
    }
    
    deinit {
        pathProbe.cancel()
    }
}
