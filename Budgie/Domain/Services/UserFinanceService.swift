import Foundation

struct UserFinanceService: FinanceServiceProtocol {
    let data: OnboardingData

    func fetchFinancialData() -> FinancialData {
        if let saved = FinancialDataStore.load() { return saved }
        return buildFromOnboarding()
    }

    private func buildFromOnboarding() -> FinancialData {
        let name = data.userName
        let words = name.split(separator: " ")
        let initials = words.prefix(2)
            .compactMap { $0.first.map(String.init) }
            .joined()
            .uppercased()

        let userAccounts: [Account] = data.accounts.map { entry in
            Account(
                id: entry.id,
                icon: entry.icon,
                shortName: entry.shortName,
                name: entry.name,
                number: "",
                balance: entry.balance,
                income: 0, expenses: 0, investments: 0,
                deltaBalance: 0, deltaIncome: 0, deltaExpenses: 0, deltaInvestments: 0
            )
        }

        // Credit accounts are liabilities (30-day float), not available funds
        let totalBalance = userAccounts
            .filter { $0.icon != .credit }
            .reduce(0.0) { $0 + $1.balance }
        let allAccount = Account(
            id: "all",
            icon: .all,
            shortName: "All Accounts",
            name: "All Accounts",
            number: "",
            balance: totalBalance,
            income: 0, expenses: 0, investments: 0,
            deltaBalance: 0, deltaIncome: 0, deltaExpenses: 0, deltaInvestments: 0
        )

        return FinancialData(
            user: UserProfile(
                name: name,
                initials: initials.isEmpty ? String(name.prefix(1)).uppercased() : initials,
                notificationCount: 0,
                currency: data.currency
            ),
            accounts: [allAccount] + userAccounts,
            expensesByCategory: [],
            incomeSources: [],
            investmentsList: [],
            recentTransactions: []
        )
    }
}
