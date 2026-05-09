import SwiftUI

/// Large-title header for tab root screens (no back button).
struct TabScreenHeader: View {

    let title: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Color.budgiePrimary)
                .tracking(-0.8)
            Spacer()
        }
        .padding(.top, 20)
        .padding(.bottom, 4)
    }
}

// MARK: -

/// Shared top navigation bar used by pushed destination screens.
/// Renders a back button, a centred title, and an invisible mirror for optical centering.
struct BudgieNavBar: View {

    let title: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        HStack {
            Button(action: { dismiss() }) {
                HStack(spacing: 5) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 13, weight: .semibold))
                    Text("Back")
                        .font(.system(size: 15, weight: .medium))
                }
                .foregroundStyle(Color.budgieAccent)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Go back")

            Spacer()

            Text(title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Color.budgiePrimary)

            Spacer()

            // Invisible mirror keeps the title visually centred.
            HStack(spacing: 5) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 13, weight: .semibold))
                Text("Back")
                    .font(.system(size: 15, weight: .medium))
            }
            .opacity(0)
            .accessibilityHidden(true)
        }
        .padding(.top, 16)
        .padding(.bottom, 10)
    }
}
