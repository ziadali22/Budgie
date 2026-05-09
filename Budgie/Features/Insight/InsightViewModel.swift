import SwiftUI

@Observable
@MainActor
final class InsightViewModel {

    var data: FinancialData
    var investmentBeingUpdated: Investment? = nil

    init(financeService: FinanceServiceProtocol) {
        data = financeService.fetchFinancialData()
    }

    func reload() {
        if let latest = FinancialDataStore.load() { data = latest }
    }

    func updateInvestmentValue(id: UUID, newAmount: Double) {
        guard newAmount > 0,
              let idx = data.investmentsList.firstIndex(where: { $0.id == id }) else { return }
        let oldAmount = data.investmentsList[idx].amount
        data.investmentsList[idx].delta = oldAmount > 0 ? ((newAmount - oldAmount) / oldAmount * 100) : 0
        data.investmentsList[idx].amount = newAmount

        // Recalculate total investments from the live list so HomeView reflects the change
        let newTotal = data.investmentsList.reduce(0.0) { $0 + $1.amount }
        let diff = newAmount - oldAmount
        for i in data.accounts.indices {
            data.accounts[i].investments = data.accounts[i].icon == .all
                ? newTotal
                : max(0, data.accounts[i].investments + diff)
        }

        investmentBeingUpdated = nil
        FinancialDataStore.save(data)
    }

    // MARK: Aggregate account (the "All Accounts" virtual entry)

    private var allAccount: Account? {
        data.accounts.first { $0.icon == .all }
    }

    // MARK: Derived state

    var netWorth: Double       { allAccount?.balance     ?? 0 }
    var netWorthDelta: Double  { allAccount?.deltaBalance ?? 0 }
    var totalIncome: Double    { allAccount?.income       ?? 0 }
    var totalExpenses: Double  { allAccount?.expenses     ?? 0 }
    var totalInvestments: Double { allAccount?.investments ?? 0 }

    var deltaIncome: Double    { allAccount?.deltaIncome      ?? 0 }
    var deltaExpenses: Double  { allAccount?.deltaExpenses    ?? 0 }
    var deltaInvestments: Double { allAccount?.deltaInvestments ?? 0 }

    var netCashFlow: Double {
        totalIncome - totalExpenses
    }

    var savingsRate: Double {
        guard totalIncome > 0 else { return 0 }
        return (netCashFlow / totalIncome) * 100
    }

    var hasSpendingData: Bool    { !data.expensesByCategory.isEmpty }
    var hasInvestmentData: Bool  { !data.investmentsList.isEmpty }
    var hasIncomeData: Bool      { !data.incomeSources.isEmpty }

    var currency: String { data.user.currency }
}
