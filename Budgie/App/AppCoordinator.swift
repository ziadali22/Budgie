import SwiftUI

@Observable
@MainActor
final class AppCoordinator: Coordinator, HomeCoordinatorProtocol {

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
}
