import Foundation

struct FinancialData: Codable, Equatable {
    let user: UserProfile
    var accounts: [Account]
    var expensesByCategory: [ExpenseCategory]
    let incomeSources: [IncomeSource]
    var investmentsList: [Investment]
    var recentTransactions: [Transaction]
}
