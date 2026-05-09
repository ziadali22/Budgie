import SwiftUI

/// Compact button that shows the active account and opens the account picker sheet.
struct AccountTriggerView: View {
    let account: Account
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            HStack(spacing: 12) {
                // Account icon tile
                Image(systemName: account.icon.symbolName)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(width: 34, height: 34)
                    .background(Color.budgiePrimary)
                    .clipShape(.rect(cornerRadius: 10))

                // Label stack
                VStack(alignment: .leading, spacing: 2) {
                    Text("Viewing")
                        .font(.system(size: 10.5, weight: .medium))
                        .foregroundStyle(Color.budgieSecondary)
                        .textCase(.uppercase)
                        .tracking(0.5)

                    HStack(spacing: 6) {
                        Text(account.name)
                            .font(.system(size: 14.5, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)

                        if !account.number.isEmpty {
                            Text(account.number)
                                .font(.system(size: 12, weight: .regular).monospacedDigit())
                                .foregroundStyle(Color.budgieSecondary)
                        }
                    }
                }

                Spacer(minLength: 0)

                // Chevron
                Image(systemName: "chevron.down")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)
                    .frame(width: 26, height: 26)
                    .background(Color.budgieWarmCream)
                    .clipShape(Circle())
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 11)
            .background(Color.budgieCard)
            .clipShape(.rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.budgieBorderMedium, lineWidth: 0.5)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Account: \(account.name)\(account.number.isEmpty ? "" : ", \(account.number)")")
        .accessibilityHint("Tap to switch account")
    }
}
