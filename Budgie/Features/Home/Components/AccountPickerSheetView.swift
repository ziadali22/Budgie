import SwiftUI

struct AccountPickerSheetView: View {
    let accounts: [Account]
    let selectedIndex: Int
    let onSelect: (Int) -> Void
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            dragHandle
            sheetHeader

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    sectionLabel("Your Accounts")
                        .padding(.horizontal, 20)
                        .padding(.top, 24)
                        .padding(.bottom, 10)

                    accountList
                        .padding(.horizontal, 20)

                    sectionLabel("Actions")
                        .padding(.horizontal, 20)
                        .padding(.top, 24)
                        .padding(.bottom, 10)

                    addAccountRow
                        .padding(.horizontal, 20)

                    Spacer().frame(height: 40)
                }
            }
            .scrollIndicators(.hidden)
        }
        .background(Color.budgieCard)
    }

    // MARK: - Drag handle

    private var dragHandle: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(Color.budgieBorderMedium)
            .frame(width: 36, height: 4)
            .padding(.top, 12)
            .padding(.bottom, 6)
    }

    // MARK: - Header

    private var sheetHeader: some View {
        HStack {
            Button { onDismiss() } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .frame(width: 28, height: 28)
                    .background(Color.budgieBackground)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close")

            Spacer()

            Text("Accounts")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(Color.budgiePrimary)
                .tracking(-0.3)

            Spacer()

            Color.clear.frame(width: 28, height: 28)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }

    // MARK: - Account list

    private var accountList: some View {
        VStack(spacing: 0) {
            ForEach(Array(accounts.enumerated()), id: \.element.id) { idx, account in
                AccountRow(
                    account: account,
                    isSelected: idx == selectedIndex,
                    isLast: idx == accounts.count - 1,
                    onTap: { onSelect(idx) }
                )
            }
        }
        .background(Color.budgieBackground)
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
    }

    // MARK: - Add account row

    private var addAccountRow: some View {
        Button(action: {}) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.budgieBorderMedium, style: StrokeStyle(lineWidth: 1, dash: [4]))
                        .frame(width: 36, height: 36)
                    Image(systemName: "plus")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("Add new account")
                        .font(.system(size: 14.5, weight: .semibold))
                        .foregroundStyle(Color.budgiePrimary)
                    Text("Connect a bank or card")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.budgieSecondary)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary.opacity(0.4))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(Color.budgieBackground)
            .clipShape(.rect(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.budgieBorder, lineWidth: 0.5)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Add new account. Connect a bank or card.")
    }

    // MARK: - Section label

    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(Color.budgieSecondary)
            .textCase(.uppercase)
            .tracking(0.6)
    }
}

// MARK: - Account row

private struct AccountRow: View {
    let account: Account
    let isSelected: Bool
    let isLast: Bool
    let onTap: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Button { onTap() } label: {
                HStack(spacing: 14) {
                    Image(systemName: account.icon.symbolName)
                        .font(.system(size: 15, weight: .medium))
                        .frame(width: 40, height: 40)
                        .foregroundStyle(isSelected ? Color.white : Color.budgiePrimary)
                        .background(isSelected ? Color.budgiePrimary : Color.white)
                        .clipShape(.rect(cornerRadius: 12))

                    Text(account.name)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(Color.budgiePrimary)

                    Spacer(minLength: 0)

                    VStack(alignment: .trailing, spacing: 3) {
                        Text(balanceText)
                            .font(.system(size: 14, weight: .medium).monospacedDigit())
                            .foregroundStyle(account.balance < 0 ? Color.budgieNegative : Color.budgiePrimary)

                        if isSelected {
                            Text("Selected")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundStyle(Color.budgieAccent)
                        }
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 14)
                .background(Color.budgieBackground)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(accessibilityText)
            .accessibilityAddTraits(isSelected ? .isSelected : [])

            if !isLast {
                Divider()
                    .padding(.leading, 14 + 40 + 14)
            }
        }
    }

    private var balanceText: String {
        let absVal = Int(Swift.abs(account.balance))
        let formatted = absVal.formatted(.number)
        return account.balance < 0 ? "\u{2212}EGP \(formatted)" : "EGP \(formatted)"
    }

    private var accessibilityText: String {
        var parts = [account.name]
        if !account.number.isEmpty { parts.append(account.number) }
        parts.append(balanceText)
        if isSelected { parts.append("selected") }
        return parts.joined(separator: ", ")
    }
}
