import SwiftUI

// MARK: - Base coordinator contract

protocol Coordinator: AnyObject {
    func start()
}

// MARK: - Home feature navigation contract

protocol HomeCoordinatorProtocol: AnyObject {
    func navigateToNotifications()
    func navigateToAccountDetails(accountID: String)
    func navigateToAllTransactions()
}
