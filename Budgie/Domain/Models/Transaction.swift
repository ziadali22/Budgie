import Foundation
import SwiftUI

// MARK: - Tile style override (for user-added transactions with custom icons)

struct TransactionTileStyle: Codable, Equatable {
    let symbol: String
    let bg: Color
    let fg: Color

    enum CodingKeys: String, CodingKey { case symbol, bg, fg }

    init(symbol: String, bg: Color, fg: Color) {
        self.symbol = symbol; self.bg = bg; self.fg = fg
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        symbol = try c.decode(String.self, forKey: .symbol)
        bg = Color(hex: try c.decode(String.self, forKey: .bg))
        fg = Color(hex: try c.decode(String.self, forKey: .fg))
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(symbol, forKey: .symbol)
        try c.encode(bg.hexString(), forKey: .bg)
        try c.encode(fg.hexString(), forKey: .fg)
    }
}

// MARK: - Category

enum TransactionCategory: String, CaseIterable, Codable {
    case coffee, groceries, housing, salary, transport
    case stock, dividend, crypto

    var isInvestment: Bool { self == .stock || self == .crypto }

    /// SF Symbol name used for category tile icons.
    var symbolName: String {
        switch self {
        case .coffee:    return "cup.and.saucer.fill"
        case .groceries: return "cart.fill"
        case .housing:   return "house.fill"
        case .salary:    return "banknote.fill"
        case .transport: return "car.fill"
        case .stock:     return "chart.line.uptrend.xyaxis"
        case .dividend:  return "dollarsign.circle.fill"
        case .crypto:    return "bitcoinsign.circle.fill"
        }
    }
}

// MARK: - Transaction model

struct Transaction: Identifiable, Codable, Equatable {
    let id: UUID
    let label: String
    let subtitle: String
    let amount: Double
    let category: TransactionCategory
    /// Merchant domain for Brandfetch logo lookup (e.g. "uber.com"). Nil shows category icon.
    let domain: String?
    /// Icon/color override for user-added transactions with a custom or unmapped category.
    let tileStyle: TransactionTileStyle?

    init(
        label: String,
        subtitle: String,
        amount: Double,
        category: TransactionCategory,
        domain: String? = nil,
        tileStyle: TransactionTileStyle? = nil
    ) {
        self.id = UUID()
        self.label = label
        self.subtitle = subtitle
        self.amount = amount
        self.category = category
        self.domain = domain
        self.tileStyle = tileStyle
    }
}
