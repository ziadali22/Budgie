import Foundation

protocol FinanceServiceProtocol: Sendable {
    func fetchFinancialData() -> FinancialData
}
