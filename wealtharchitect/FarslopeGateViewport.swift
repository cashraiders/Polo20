import SwiftUI
import UIKit
@preconcurrency import WebKit

struct DraftGateViewportBridge: UIViewRepresentable {
    let url: String
    let viewModel: DraftGateFlowDirector
    private let viewportAgentToken = draftGateMakeViewportUserAgentString()

    func makeUIView(context: Context) -> WKWebView {
        let viewportSurface = WKWebView(
            frame: .zero,
            configuration: draftGateBuildViewportKitConfiguration()
        )
        draftGateApplyViewport(viewportSurface, coordinator: context.coordinator)
        draftGateLoadViewportRequestIfValid(viewportSurface)

        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(
            context.coordinator,
            action: #selector(DraftGateViewportPilot.draftGatePerformViewportPullToRefresh(_:)),
            for: .valueChanged
        )
        refreshControl.tintColor = .black
        viewportSurface.scrollView.refreshControl = refreshControl

        return viewportSurface
    }

    func updateUIView(_ viewportSurface: WKWebView, context: Context) {}

    func makeCoordinator() -> DraftGateViewportPilot {
        DraftGateViewportPilot(self)
    }

    func draftGateReloadViewportPage(_ viewportSurface: WKWebView) {
        viewportSurface.reload()
    }

    private func draftGateBuildViewportKitConfiguration() -> WKWebViewConfiguration {
        let configuration = WKWebViewConfiguration()
        let prefs = WKWebpagePreferences()
        prefs.allowsContentJavaScript = true
        configuration.defaultWebpagePreferences = prefs
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.allowsAirPlayForMediaPlayback = true
        configuration.allowsPictureInPictureMediaPlayback = true
        return configuration
    }

    private func draftGateApplyViewport(_ viewportSurface: WKWebView, coordinator: DraftGateViewportPilot) {
        viewportSurface.navigationDelegate = coordinator
        viewportSurface.customUserAgent = viewportAgentToken
        viewportSurface.allowsBackForwardNavigationGestures = true
        viewportSurface.scrollView.showsHorizontalScrollIndicator = false
    }

    private func draftGateLoadViewportRequestIfValid(_ viewportSurface: WKWebView) {
        guard let url = URL(string: url) else { return }
        viewportSurface.load(URLRequest(url: url))
    }
}

final class DraftGateViewportPilot: NSObject, WKNavigationDelegate {
    let viewportBridge: DraftGateViewportBridge

    init(_ container: DraftGateViewportBridge) {
        self.viewportBridge = container
    }

    @objc func draftGatePerformViewportPullToRefresh(_ sender: UIRefreshControl) {
        if let viewportSurface = sender.draftGateFirstSuperview(matching: WKWebView.self) {
            viewportBridge.draftGateReloadViewportPage(viewportSurface)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            sender.endRefreshing()
        }
    }

    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        navigationAction.request.url.map(draftGateNoteViewportDestinationIfNeeded)
        decisionHandler(draftGateViewportNavigationPolicy(navigationAction))
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        DraftGateStoreScoreBroker.shared.draftGateRequestInAppReviewAfterEligibilityDelay()
    }

    private func draftGateNoteViewportDestinationIfNeeded(_ url: URL) {
        guard viewportBridge.viewModel.remoteManifest.persistNav else {
            DraftGatePrefsRegistry.shared.text = ""
            return
        }
        DraftGatePrefsRegistry.shared.text = viewportBridge.url
    }

    private func draftGateViewportNavigationPolicy(_ navigationAction: WKNavigationAction) -> WKNavigationActionPolicy {
        guard let url = navigationAction.request.url, let scheme = url.scheme else {
            return .allow
        }

        let externalSchemes = viewportBridge.viewModel.remoteManifest.openSchemes
        if externalSchemes.contains(scheme) {
            UIApplication.shared.open(url)
            return .cancel
        }
        return .allow
    }
}

private func draftGateMakeViewportUserAgentString() -> String {
    let device = UIDevice.current
    let osVersion = device.systemVersion.replacingOccurrences(of: ".", with: "_")

    return """
    Mozilla/5.0 (\(device.model); CPU \(device.model) OS \(osVersion) like Mac OS X) \
    AppleWebKit/605.1.15 (KHTML, like Gecko) Version/\(device.systemVersion) Mobile/15E148 Safari/604.1
    """
}

extension UIView {
    func draftGateFirstSuperview<T: UIView>(matching type: T.Type) -> T? {
        if let view = self as? T {
            return view
        }
        return superview?.draftGateFirstSuperview(matching: type)
    }
}
