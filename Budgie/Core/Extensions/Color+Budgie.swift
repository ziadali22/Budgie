import SwiftUI
import UIKit

extension Color {
    // MARK: - Backgrounds
    static let budgieBackground = Color(hex: "#F2F4F4")
    static let budgieCard = Color.white
    static let budgieWarmCream = Color(hex: "#F4F1EA")

    // MARK: - Text
    static let budgiePrimary = Color(hex: "#0F0F0F")
    static let budgieSubtle = Color(hex: "#1A1A1A")
    static let budgieSecondary = Color(hex: "#8A8A8A")
    static let budgieTertiary = Color(hex: "#A8A8A8")

    // MARK: - Brand accents
    /// Sage green accent — oklch(0.62 0.11 160)
    static let budgieAccent = Color(hex: "#389978")
    /// Amber dot / balance label — oklch(0.72 0.15 75)
    static let budgieAmber = Color(hex: "#D49F1E")

    // MARK: - Semantic
    /// Positive (income) — oklch(0.52 0.15 145)
    static let budgiePositive = Color(hex: "#2E8F47")
    /// Negative (expenses) — oklch(0.58 0.18 27)
    static let budgieNegative = Color(hex: "#B84219")

    // MARK: - Tinted backgrounds
    static let budgiePositiveTint = Color(hex: "#E8F7ED")
    static let budgieNegativeTint = Color(hex: "#FAEDE8")
    static let budgieInvestColor = Color(hex: "#4A90D9")
    static let budgieInvestTint = Color(hex: "#E8EFFA")

    // MARK: - Category tones (background / foreground pairs)
    static let catHousingBg = Color(hex: "#F9EDD8")
    static let catHousingFg = Color(hex: "#8B4A20")
    static let catGroceriesBg = Color(hex: "#DFF5E6")
    static let catGroceriesFg = Color(hex: "#2A7840")
    static let catTransportBg = Color(hex: "#E0EDFF")
    static let catTransportFg = Color(hex: "#2A508B")
    static let catCoffeeBg = Color(hex: "#FAF0E0")
    static let catCoffeeFg = Color(hex: "#7A4820")
    static let catSalaryBg = Color(hex: "#DFF5E6")
    static let catSalaryFg = Color(hex: "#2A7840")
    static let catInterestBg = Color(hex: "#FFF3D4")
    static let catInterestFg = Color(hex: "#8B6A10")
    static let catDividendBg = Color(hex: "#FFF3D4")
    static let catDividendFg = Color(hex: "#8B6A10")
    static let catIndexBg = Color(hex: "#E0EDFF")
    static let catIndexFg = Color(hex: "#2A508B")
    static let catCryptoBg = Color(hex: "#FDECD8")
    static let catCryptoFg = Color(hex: "#8B4010")
    static let catOtherBg = Color(hex: "#EEE8FC")
    static let catOtherFg = Color(hex: "#5A4A7A")

    // MARK: - Borders
    static let budgieBorder = Color.black.opacity(0.06)
    static let budgieBorderMedium = Color.black.opacity(0.08)

    // MARK: - Hex round-trip helpers

    /// Returns the colour as a "#RRGGBB" hex string (used for Codable persistence).
    func hexString() -> String {
        let ui = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        ui.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }

    // MARK: - Hex initialiser
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}
