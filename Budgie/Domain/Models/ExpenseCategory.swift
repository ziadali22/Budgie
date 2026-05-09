import Foundation

struct ExpenseCategory: Identifiable, Codable, Equatable {
    let id: UUID
    let label: String
    var amount: Double
    var percentage: Double
    let category: TransactionCategory

    init(label: String, amount: Double, percentage: Double, category: TransactionCategory) {
        self.id = UUID()
        self.label = label
        self.amount = amount
        self.percentage = percentage
        self.category = category
    }
}
