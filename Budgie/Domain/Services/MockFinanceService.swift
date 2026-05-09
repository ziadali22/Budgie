import Foundation

struct MockFinanceService: FinanceServiceProtocol {
    func fetchFinancialData() -> FinancialData {
        FinancialData(
            user: UserProfile(name: "Ava", initials: "AM", notificationCount: 3, currency: "EGP"),
            accounts: Self.accounts,
            expensesByCategory: Self.expensesByCategory,
            incomeSources: Self.incomeSources,
            investmentsList: Self.investmentsList,
            recentTransactions: Self.recentTransactions
        )
    }
}

// MARK: - Static seed data

private extension MockFinanceService {
    static let accounts: [Account] = [
        Account(id: "all",     icon: .all,     shortName: "All Accounts",  name: "All Accounts",           number: "",
                balance: 409_702.98, income: 48_020, expenses: 18_454.42, investments: 71_600,
                deltaBalance: 3.1, deltaIncome: 6.4, deltaExpenses: -2.2, deltaInvestments: 12.6),
        Account(id: "main",    icon: .main,    shortName: "Main",          name: "Main · Current",         number: "•• 4291",
                balance: 142_382.58, income: 34_200, expenses: 10_974.32, investments: 0,
                deltaBalance: 4.2, deltaIncome: 8.1, deltaExpenses: -3.4, deltaInvestments: 0),
        Account(id: "debit",   icon: .debit,   shortName: "Debit Card",    name: "Debit · Everyday",       number: "•• 7733",
                balance: 18_420, income: 0, expenses: 3_840.10, investments: 0,
                deltaBalance: -2.6, deltaIncome: 0, deltaExpenses: 1.4, deltaInvestments: 0),
        Account(id: "credit",  icon: .credit,  shortName: "Credit Card",   name: "Credit · Visa Platinum", number: "•• 0148",
                balance: -6_420, income: 0, expenses: 6_420, investments: 0,
                deltaBalance: -5.4, deltaIncome: 0, deltaExpenses: 4.8, deltaInvestments: 0),
        Account(id: "savings", icon: .savings, shortName: "Savings",       name: "Savings · High-Yield",   number: "•• 8820",
                balance: 218_400, income: 1_820, expenses: 0, investments: 71_600,
                deltaBalance: 1.1, deltaIncome: 0.3, deltaExpenses: 0, deltaInvestments: 12.6),
        Account(id: "joint",   icon: .joint,   shortName: "Joint",         name: "Joint · Household",      number: "•• 1140",
                balance: 48_920.40, income: 12_000, expenses: 7_480.10, investments: 0,
                deltaBalance: -0.8, deltaIncome: 0, deltaExpenses: 2.1, deltaInvestments: 0),
    ]

    static let expensesByCategory: [ExpenseCategory] = [
        ExpenseCategory(label: "Housing",          amount: 4_900,    percentage: 44.7, category: .housing),
        ExpenseCategory(label: "Groceries",        amount: 2_061,    percentage: 18.8, category: .groceries),
        ExpenseCategory(label: "Transport",        amount: 1_432.50, percentage: 13.1, category: .transport),
        ExpenseCategory(label: "Coffee & Dining",  amount: 1_592.10, percentage: 14.5, category: .coffee),
        ExpenseCategory(label: "Other",            amount:   988.72, percentage:  9.0, category: .groceries),
    ]

    static let incomeSources: [IncomeSource] = [
        IncomeSource(label: "Salary — Acme Co.", amount: 29_000, dateLabel: "Apr 1",  category: .salary),
        IncomeSource(label: "Freelance",         amount:  4_200, dateLabel: "Apr 9",  category: .salary),
        IncomeSource(label: "Interest",          amount:  1_000, dateLabel: "Apr 14", category: .dividend),
    ]

    static let investmentsList: [Investment] = [
        Investment(label: "Index — VOO", amount: 42_100, delta:  2.1, category: .stock),
        Investment(label: "Dividends",   amount: 15_500, delta:  0.8, category: .dividend),
        Investment(label: "Crypto",      amount: 14_000, delta: -1.4, category: .crypto),
    ]

    static let recentTransactions: [Transaction] = [
        Transaction(label: "Costa Coffee",      subtitle: "Today · 08:12",     amount:    -62,    category: .coffee,    domain: "costa.co.uk"),
        Transaction(label: "Gourmet Market",    subtitle: "Yesterday · 19:04", amount:   -420.50, category: .groceries, domain: nil),
        Transaction(label: "Dividend — VOO",    subtitle: "Apr 14 · 10:00",    amount:    210.50, category: .dividend,  domain: "vanguard.com"),
        Transaction(label: "Uber",              subtitle: "Apr 13 · 22:41",    amount:    -92,    category: .transport, domain: "uber.com"),
        Transaction(label: "Salary — Acme Co.", subtitle: "Apr 1 · 09:00",     amount: 29_000,    category: .salary,    domain: nil),
        Transaction(label: "Rent — April",      subtitle: "Apr 1 · 08:00",     amount:  -4_900,   category: .housing,   domain: nil),
    ]
}
