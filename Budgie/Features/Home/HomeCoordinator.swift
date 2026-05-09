import SwiftUI

// MARK: - Destination

enum HomeDestination: Hashable {
    case notifications
    case accountDetails(accountID: String)
    case allTransactions
    case bills
    case insight
    case settings
}

// MARK: - Coordinator

@Observable
@MainActor
final class HomeCoordinator: Coordinator, HomeCoordinatorProtocol {

    var navigationPath = NavigationPath()

    func start() { }

    // MARK: HomeCoordinatorProtocol

    func navigateToNotifications() {
        navigationPath.append(HomeDestination.notifications)
    }

    func navigateToAccountDetails(accountID: String) {
        navigationPath.append(HomeDestination.accountDetails(accountID: accountID))
    }

    func navigateToAllTransactions() {
        navigationPath.append(HomeDestination.allTransactions)
    }

    func navigateToBills() {
        navigationPath.append(HomeDestination.bills)
    }

    func navigateToInsight() {
        navigationPath.append(HomeDestination.insight)
    }

    func navigateToSettings() {
        navigationPath.append(HomeDestination.settings)
    }
}
