import Foundation

struct BillItem: Identifiable, Codable, Equatable {
    let id: UUID
    let title: String
    let subtitle: String   // e.g. "Monthly · Housing"
    let amount: Double     // always positive — expense context is implied
    let dueDay: Int        // day of month the bill is due
    let category: TransactionCategory
    var isPaid: Bool
    var domain: String? = nil
}
