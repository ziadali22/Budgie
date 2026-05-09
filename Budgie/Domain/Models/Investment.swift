import Foundation
import SwiftUI

struct Investment: Identifiable, Codable, Equatable {
    let id: UUID
    let label: String
    var amount: Double
    var delta: Double
    let category: TransactionCategory
    let tileStyle: TransactionTileStyle?

    init(label: String, amount: Double, delta: Double, category: TransactionCategory, tileStyle: TransactionTileStyle? = nil) {
        self.id = UUID()
        self.label = label
        self.amount = amount
        self.delta = delta
        self.category = category
        self.tileStyle = tileStyle
    }
}
