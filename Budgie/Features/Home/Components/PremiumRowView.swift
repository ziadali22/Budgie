import SwiftUI

/// A single row inside a card group — category tile (or brand logo), label/subtitle, right-aligned amount.
struct PremiumRowView: View {
    let category: TransactionCategory
    /// Merchant domain for Brandfetch logo (e.g. "uber.com"). Nil falls back to category icon.
    var domain: String? = nil
    /// Icon/color override for user-added transactions.
    var tileStyle: TransactionTileStyle? = nil
    let label: String
    let subtitle: String?
    let rightText: String
    let rightColor: Color
    let rightSubText: String?
    let rightSubColor: Color?
    var isLast: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                if let domain {
                    BrandLogoView(domain: domain, fallbackCategory: category)
                } else {
                    CategoryTileView(category: category, styleOverride: tileStyle)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(label)
                        .font(.system(size: 14.5, weight: .semibold))
                        .foregroundStyle(Color.budgiePrimary)

                    if let subtitle {
                        Text(subtitle)
                            .font(.system(size: 12))
                            .foregroundStyle(Color.budgieSecondary)
                    }
                }

                Spacer(minLength: 0)

                VStack(alignment: .trailing, spacing: 2) {
                    Text(rightText)
                        .font(.system(size: 14.5, weight: .semibold).monospacedDigit())
                        .foregroundStyle(rightColor)
                        .tracking(-0.2)

                    if let sub = rightSubText {
                        Text(sub)
                            .font(.system(size: 11, weight: rightSubColor != nil ? .semibold : .medium).monospacedDigit())
                            .foregroundStyle(rightSubColor ?? Color.budgieSecondary)
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)

            if !isLast {
                Divider()
                    .padding(.leading, 14 + 40 + 12)
            }
        }
        .background(Color.budgieCard)
    }
}
