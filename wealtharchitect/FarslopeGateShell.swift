import SwiftUI

public struct DraftGatePortalShell<Content: View, Loader: View>: View {
    private let loader: Loader
    private let content: Content
    @StateObject private var viewModel = DraftGateFlowDirector()
    @Environment(\.scenePhase) private var scenePhase

    public init(loader: Loader, @ViewBuilder content: () -> Content) {
        self.loader = loader
        self.content = content()
    }

    public init() where Content == EmptyView, Loader == EmptyView {
        self.loader = EmptyView()
        self.content = EmptyView()
    }

    public var body: some View {
        ZStack {
            if viewModel.activeSurface == .draftGateLocalLane {
                content
                    .environment(\.draftGateRemoteManifest, viewModel.remoteManifest)
            } else if viewModel.activeSurface == .draftGateExternalLane {
                if let url = viewModel.externalLaneURLString {
                    DraftGateViewportBridge(url: url, viewModel: viewModel)
                }
            } else if viewModel.activeSurface == .draftGateWarmupLane {
                loader
            }
        }
        .onAppear(perform: draftGateRefreshInAppReviewEligibilityIfNeeded)
        .onChange(of: scenePhase) { newPhase in
            if newPhase == .active {
                draftGateRefreshInAppReviewEligibilityIfNeeded()
            }
        }
    }

    private func draftGateRefreshInAppReviewEligibilityIfNeeded() {
        DraftGateStoreScoreBroker.shared.draftGateRequestInAppReviewAfterEligibilityDelay()
    }
}

private struct DraftGateRemoteManifestKey: EnvironmentKey {
    static let defaultValue = DraftGateRemoteManifest.fallback
}

extension EnvironmentValues {
    var draftGateRemoteManifest: DraftGateRemoteManifest {
        get { self[DraftGateRemoteManifestKey.self] }
        set { self[DraftGateRemoteManifestKey.self] = newValue }
    }
}
