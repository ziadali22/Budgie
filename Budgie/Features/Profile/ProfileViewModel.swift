import SwiftUI

@Observable
@MainActor
final class ProfileViewModel {

    // MARK: Published state
    var isPremiumSheetPresented: Bool = false
    var isSignOutConfirmPresented: Bool = false
    var selectedBillingCycle: BillingCycle = .annual

    // MARK: Data
    let user: UserProfile
    let accountCount: Int
    let premiumStatus: PremiumStatus

    // MARK: Init
    init(financeService: FinanceServiceProtocol) {
        let data = financeService.fetchFinancialData()
        self.user = data.user
        self.accountCount = data.accounts.count
        self.premiumStatus = PremiumStatus(plan: .free, renewsAt: nil)
    }

    // MARK: Intents

    func openPremiumSheet() {
        isPremiumSheetPresented = true
    }

    func closePremiumSheet() {
        isPremiumSheetPresented = false
    }

    func confirmSignOut() {
        isSignOutConfirmPresented = true
    }

    func handleUpgrade() {
        // TODO: connect to StoreKit
        isPremiumSheetPresented = false
    }
}
