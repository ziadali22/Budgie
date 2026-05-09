import SwiftUI

@main
struct BudgieApp: App {

    @State private var container = DIContainer()
    @State private var onboardingComplete = OnboardingService.isComplete

    var body: some Scene {
        WindowGroup {
            ZStack {
                if onboardingComplete {
                    MainTabView()
                        .environment(\.diContainer, container)
                        .transition(
                            .asymmetric(
                                insertion: .scale(scale: 0.93, anchor: .center)
                                    .combined(with: .opacity),
                                removal: .opacity
                            )
                        )
                } else {
                    OnboardingView {
                        container.resetFinanceService()
                        withAnimation(.spring(response: 0.58, dampingFraction: 0.82)) {
                            onboardingComplete = true
                        }
                    }
                    .transition(
                        .asymmetric(
                            insertion: .opacity,
                            removal: .scale(scale: 1.08, anchor: .center)
                                .combined(with: .opacity)
                        )
                    )
                }
            }
            .preferredColorScheme(.light)
        }
    }
}
