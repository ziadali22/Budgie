import SwiftUI

/// Coloured tonal tile with a category icon — used in PremiumRowView.
struct CategoryTileView: View {
    let category: TransactionCategory
    var size: CGFloat = 40
    /// When present, overrides the category-derived symbol and colors.
    var styleOverride: TransactionTileStyle? = nil

    private var toneColor: (bg: Color, fg: Color) {
        if let s = styleOverride { return (s.bg, s.fg) }
        switch category {
        case .housing:   return (Color.catHousingBg,   Color.catHousingFg)
        case .groceries: return (Color.catGroceriesBg, Color.catGroceriesFg)
        case .transport: return (Color.catTransportBg, Color.catTransportFg)
        case .coffee:    return (Color.catCoffeeBg,    Color.catCoffeeFg)
        case .salary:    return (Color.catSalaryBg,    Color.catSalaryFg)
        case .dividend:  return (Color.catDividendBg,  Color.catDividendFg)
        case .stock:     return (Color.catIndexBg,     Color.catIndexFg)
        case .crypto:    return (Color.catCryptoBg,    Color.catCryptoFg)
        }
    }

    private var symbol: String {
        styleOverride?.symbol ?? category.symbolName
    }

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: size * 0.40, weight: .medium))
            .foregroundStyle(toneColor.fg)
            .frame(width: size, height: size)
            .background(toneColor.bg)
            .clipShape(.rect(cornerRadius: size * 0.30))
            .overlay {
                RoundedRectangle(cornerRadius: size * 0.30)
                    .stroke(Color.black.opacity(0.04), lineWidth: 0.5)
            }
            .accessibilityHidden(true)
    }
}
