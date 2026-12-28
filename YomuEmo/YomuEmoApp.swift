import SwiftUI
import GoogleMobileAds
import AppTrackingTransparency

@main
struct YomuEmoApp: App {
    @State private var store = StoreManager.shared
    @State private var didStartAds = false

    var body: some Scene {
        WindowGroup {
            Group {
                if store.hasCompletedOnboarding {
                    MainTabView()
                        .transition(.opacity.combined(with: .scale(scale: 0.98)))
                } else {
                    WelcomeView()
                        .transition(.opacity)
                }
            }
            .animation(DS.Motion.gentle, value: store.hasCompletedOnboarding)
            .preferredColorScheme(.dark)
            .task {
                await requestTrackingThenStartAds()
            }
        }
    }

    @MainActor
    private func requestTrackingThenStartAds() async {
        try? await Task.sleep(nanoseconds: 700_000_000)
        _ = await ATTrackingManager.requestTrackingAuthorization()
        guard !didStartAds else { return }
        didStartAds = true
        MobileAds.shared.start(completionHandler: nil)
    }
}
