import SwiftUI

/// Shows a brand logo from logo.dev. Falls back to `CategoryTileView` if unavailable.
struct BrandLogoView: View {
    let domain: String
    let fallbackCategory: TransactionCategory
    var size: CGFloat = 40

    private var logoURL: URL? {
        URL(string: "https://img.logo.dev/\(domain)?token=\(BudgieConfig.logoDevToken)&size=200&format=png")
    }

    var body: some View {
        AsyncImage(url: logoURL) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: size, height: size)
                    .clipShape(.rect(cornerRadius: size * 0.30))
                    .overlay {
                        RoundedRectangle(cornerRadius: size * 0.30)
                            .stroke(Color.black.opacity(0.06), lineWidth: 0.5)
                    }
                    .transition(.opacity.animation(.easeIn(duration: 0.2)))
            default:
                CategoryTileView(category: fallbackCategory, size: size)
            }
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}
