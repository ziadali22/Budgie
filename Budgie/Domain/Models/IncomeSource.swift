import Foundation
import SwiftUI

struct IncomeSource: Identifiable, Codable, Equatable {
    let id: UUID
    let label: String
    let amount: Double
    let dateLabel: String
    let category: TransactionCategory
    let tileStyle: TransactionTileStyle?

    init(label: String, amount: Double, dateLabel: String, category: TransactionCategory, tileStyle: TransactionTileStyle? = nil) {
        self.id = UUID()
        self.label = label
        self.amount = amount
        self.dateLabel = dateLabel
        self.category = category
        self.tileStyle = tileStyle
    }
}
