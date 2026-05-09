import SwiftUI

struct MainTabView: View {

    @State private var activeTab: HomeTab = .home
    @State private var homeCoordinator = HomeCoordinator()
    @Environment(\.diContainer) private var container

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $activeTab) {
                // Home tab — keeps its own NavigationStack for drill-down screens
                NavigationStack(path: $homeCoordinator.navigationPath) {
                    HomeView(viewModel: container.makeHomeViewModel(coordinator: homeCoordinator))
                        .navigationBarHidden(true)
                        .navigationDestination(for: HomeDestination.self) { destination in
                            homeDestinationView(for: destination)
                        }
                }
                .tag(HomeTab.home)
                .toolbar(.hidden, for: .tabBar)

                // Bills tab
                NavigationStack {
                    BillsView(viewModel: container.makeBillsViewModel())
                }
                .tag(HomeTab.bills)
                .toolbar(.hidden, for: .tabBar)

                // Insight tab
                NavigationStack {
                    InsightView(viewModel: container.makeInsightViewModel())
                }
                .tag(HomeTab.insight)
                .toolbar(.hidden, for: .tabBar)

                // Settings tab
                NavigationStack {
                    SettingsView(viewModel: container.makeSettingsViewModel())
                }
                .tag(HomeTab.settings)
                .toolbar(.hidden, for: .tabBar)
            }
            .ignoresSafeArea(edges: .bottom)

            // Custom frosted-glass tab bar always on top
            TabBarView(activeTab: activeTab, onSelect: { activeTab = $0 })
        }
    }

    // MARK: - Home deep-navigation destinations

    @ViewBuilder
    private func homeDestinationView(for destination: HomeDestination) -> some View {
        switch destination {
        case .notifications:
            Text("Notifications").navigationTitle("Notifications")
        case .accountDetails(let id):
            Text("Account \(id)").navigationTitle("Account Details")
        case .allTransactions:
            Text("All Transactions").navigationTitle("Transactions")
        case .bills:
            BillsView(viewModel: container.makeBillsViewModel())
        case .insight:
            InsightView(viewModel: container.makeInsightViewModel())
        case .settings:
            SettingsView(viewModel: container.makeSettingsViewModel())
        }
    }
}
