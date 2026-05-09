import SwiftUI

@Observable
@MainActor
final class SettingsViewModel {

    // MARK: Data
    let user: UserProfile
    let accountCount: Int
    let premiumStatus: PremiumStatus

    // MARK: Navigation state
    var isProfilePresented: Bool = false
    var isSignOutConfirmPresented: Bool = false

    // MARK: Init
    init(financeService: FinanceServiceProtocol) {
        let financialData = financeService.fetchFinancialData()
        user = financialData.user
        // Exclude the virtual "all accounts" entry from the displayed count.
        accountCount = financialData.accounts.filter { $0.icon != .all }.count
        premiumStatus = PremiumStatus(plan: .free, renewsAt: nil)
    }

    // MARK: Intents

    func openProfile()      { isProfilePresented = true }
    func confirmSignOut()   { isSignOutConfirmPresented = true }
}
