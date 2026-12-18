import SwiftUI

@main
struct FarslopeApp: App {
    @UIApplicationDelegateAdaptor(DraftGateAppLifecycleAnchor.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            DraftGatePortalShell(loader: FarslopeLaunchView()) {
                FarslopeRootView()
            }
        }
    }
}
