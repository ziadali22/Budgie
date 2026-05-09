import SwiftUI

// MARK: - Metric type

enum MetricType: String, CaseIterable {
    case income      = "Income"
    case expenses    = "Expenses"
    case investments = "Invest"
}

// MARK: - Tab type

enum HomeTab: String, CaseIterable {
    case home     = "Home"
    case bills    = "Bills"
    case insight  = "Insight"
    case settings = "Settings"

    var symbolName: String {
        switch self {
        case .home:     return "house"
        case .bills:    return "doc.text"
        case .insight:  return "chart.bar"
        case .settings: return "gearshape"
        }
    }

    var filledSymbolName: String { symbolName + ".fill" }
}

// MARK: - ViewModel

@Observable
@MainActor
final class HomeViewModel {

    // MARK: Published state
    var selectedAccountIndex: Int = 0
    var activeMetric: MetricType = .expenses
    var isAccountPickerPresented: Bool = false
    var isAddActionPresented: Bool = false

    // MARK: Dependencies
    var financialData: FinancialData
    weak var coordinator: HomeCoordinatorProtocol?

    // MARK: Init
    init(financeService: FinanceServiceProtocol, coordinator: HomeCoordinatorProtocol? = nil) {
        self.financialData = financeService.fetchFinancialData()
        self.coordinator = coordinator
    }

    // MARK: Derived state

    var selectedAccount: Account {
        financialData.accounts[selectedAccountIndex]
    }

    var currency: String { financialData.user.currency }

    // MARK: Intents

    func selectAccount(at index: Int) {
        selectedAccountIndex = index
        isAccountPickerPresented = false
    }

    func selectMetric(_ metric: MetricType) {
        withAnimation(.spring(duration: 0.3)) {
            activeMetric = metric
        }
    }

    func openAccountPicker() {
        isAccountPickerPresented = true
    }

    func reload() {
        if let latest = FinancialDataStore.load() { financialData = latest }
    }

    func openAddAction() {
        isAddActionPresented = true
    }

    func openNotifications() {
        coordinator?.navigateToNotifications()
    }

    func openAllTransactions() {
        coordinator?.navigateToAllTransactions()
    }

    func addTransaction(type: AddActionType, amount: Double, categoryItem: TransactionCategoryItem, account: Account) {
        guard amount > 0 else { return }

        // Investments don't leave the user's wealth — balance is unchanged, only the investments metric grows.
        let balanceImpact: Double = switch type {
            case .income:     amount
            case .expense:    -amount
            case .investment: 0
        }
        let txAmount: Double = (type == .expense) ? -amount : amount

        let tileStyle = TransactionTileStyle(
            symbol: categoryItem.symbol,
            bg: categoryItem.bg,
            fg: categoryItem.fg
        )

        let tx = Transaction(
            label: categoryItem.name,
            subtitle: "\(type.rawValue) · Today",
            amount: txAmount,
            category: categoryItemToTransactionCategory(categoryItem),
            tileStyle: tileStyle
        )

        // Update selected account balance and metrics
        if let idx = financialData.accounts.firstIndex(where: { $0.id == account.id }) {
            financialData.accounts[idx].balance += balanceImpact
            if type == .expense    { financialData.accounts[idx].expenses    += amount }
            if type == .income     { financialData.accounts[idx].income      += amount }
            if type == .investment { financialData.accounts[idx].investments += amount }
        }

        // Update the "all" account balance and metrics
        if let allIdx = financialData.accounts.firstIndex(where: { $0.icon == .all }) {
            financialData.accounts[allIdx].balance += balanceImpact
            if type == .expense    { financialData.accounts[allIdx].expenses    += amount }
            if type == .income     { financialData.accounts[allIdx].income      += amount }
            if type == .investment { financialData.accounts[allIdx].investments += amount }
        }

        // Add new investment to the portfolio list
        if type == .investment {
            let inv = Investment(
                label: categoryItem.name,
                amount: amount,
                delta: 0,
                category: categoryItemToTransactionCategory(categoryItem),
                tileStyle: tileStyle
            )
            financialData.investmentsList.append(inv)
        }

        // Prepend to recent transactions
        financialData.recentTransactions.insert(tx, at: 0)

        // Update matching expense category amount
        if type == .expense {
            for i in 0..<financialData.expensesByCategory.count {
                if financialData.expensesByCategory[i].label.caseInsensitiveCompare(categoryItem.name) == .orderedSame {
                    financialData.expensesByCategory[i].amount += amount
                    break
                }
            }
        }

        isAddActionPresented = false
        FinancialDataStore.save(financialData)
    }

    private func categoryItemToTransactionCategory(_ item: TransactionCategoryItem) -> TransactionCategory {
        switch item.id {
        case "housing":             return .housing
        case "transport", "fuel":   return .transport
        case "food":                return .groceries
        case "salary":              return .salary
        case "dividend":            return .dividend
        case "stocks", "funds", "realestate", "bonds": return .stock
        case "crypto":              return .crypto
        default:                    return .groceries
        }
    }
}
