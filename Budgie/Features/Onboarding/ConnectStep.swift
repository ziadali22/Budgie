import SwiftUI

// MARK: - Account draft
// Observable class so bindings to individual fields never touch the parent array,
// avoiding the @Observable exclusivity violation that occurs with struct arrays.

@Observable
final class AccountDraft: Identifiable {
    let id = UUID()
    var bankName = ""
    var last4 = ""
    var balance = ""
}

// MARK: - Connect step

struct ConnectStep: View {

    @Bindable var formData: OnboardingFormData
    let onContinue: () -> Void

    private var canAdd: Bool { formData.accountDrafts.count < 2 }

    private var filledCount: Int {
        formData.accountDrafts.filter { !$0.bankName.trimmingCharacters(in: .whitespaces).isEmpty }.count
    }

    private var ctaLabel: String {
        filledCount > 0 ? "Save \(filledCount) account\(filledCount > 1 ? "s" : "")" : "Skip for now"
    }

    var body: some View {
        VStack(spacing: 0) {

            // Header
            VStack(alignment: .leading, spacing: 8) {
                EyebrowLabel(text: "Your accounts")

                Text("Add your\naccounts.")
                    .font(.system(size: 29, weight: .heavy))
                    .tracking(-1.1)
                    .foregroundStyle(Color.budgiePrimary)

                Text("Up to 2 accounts. Add your bank name, last 4 digits, and balance.")
                    .font(.system(size: 14.5))
                    .foregroundStyle(Color(hex: "#7A7A7A"))
                    .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 28)
            .padding(.bottom, 24)
            .onboardingEntrance(delay: 0)

            // Scrollable card area
            ScrollView(showsIndicators: false) {
                VStack(spacing: 12) {
                    ForEach(formData.accountDrafts) { draft in
                        let idx = formData.accountDrafts.firstIndex(where: { $0.id == draft.id }) ?? 0
                        AccountEntryCard(
                            draft: draft,
                            paletteIndex: idx,
                            currency: formData.currency,
                            onRemove: {
                                HapticFeedbackManager.shared.medium()
                                let idToRemove = draft.id
                                withAnimation(.spring(duration: 0.28)) {
                                    formData.accountDrafts.removeAll { $0.id == idToRemove }
                                }
                            }
                        )
                        .onboardingEntrance(delay: Double(idx) * 0.07 + 0.1)
                    }

                    if canAdd {
                        AddAccountDashedButton {
                            HapticFeedbackManager.shared.light()
                            withAnimation(.spring(duration: 0.28)) {
                                formData.accountDrafts.append(AccountDraft())
                            }
                        }
                        .transition(.asymmetric(
                            insertion: .opacity.combined(with: .move(edge: .bottom)),
                            removal: .opacity
                        ))
                    }
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 16)
                .animation(.spring(duration: 0.28), value: formData.accountDrafts.count)
            }
            .scrollDismissesKeyboard(.interactively)

            DarkCTA(label: ctaLabel, enabled: true, action: onContinue)
                .padding(.horizontal, 28)
                .padding(.bottom, 40)
                .onboardingEntrance(delay: 0.36)
                .animation(.spring(duration: 0.22), value: ctaLabel)
        }
        .simultaneousGesture(
            TapGesture().onEnded {
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            }
        )
    }
}

// MARK: - Card gradient palettes

private let kCardGradients: [(Color, Color)] = [
    (Color(hex: "#0A2D6E"), Color(hex: "#1A5FBD")),
    (Color(hex: "#2D1B69"), Color(hex: "#5A3FA0"))
]

// MARK: - Account entry card

private struct AccountEntryCard: View {

    @Bindable var draft: AccountDraft
    let paletteIndex: Int
    let currency: String
    let onRemove: () -> Void

    private var gradientColors: [Color] {
        let p = kCardGradients[paletteIndex % kCardGradients.count]
        return [p.0, p.1]
    }

    var body: some View {
        VStack(spacing: 0) {

            // Gradient header strip
            ZStack {
                LinearGradient(
                    colors: gradientColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                // Chip (top-left)
                RoundedRectangle(cornerRadius: 3)
                    .fill(LinearGradient(
                        colors: [Color(hex: "#F5D98B"), Color(hex: "#C9960A")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 22, height: 16)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding(.top, 12)
                    .padding(.leading, 16)

                // Remove button (top-right)
                Button(action: onRemove) {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.18))
                            .frame(width: 24, height: 24)
                        Image(systemName: "xmark")
                            .font(.system(size: 8, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .padding(.top, 12)
                .padding(.trailing, 16)
                .accessibilityLabel("Remove account")

                // Card number preview (bottom-left)
                Text(draft.last4.isEmpty ? "•••• •••• •••• ••••" : "•••• •••• •••• \(draft.last4)")
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundStyle(Color.white.opacity(0.7))
                    .tracking(1.5)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                    .padding(.bottom, 10)
                    .padding(.leading, 16)
                    .animation(.none, value: draft.last4)
            }
            .frame(height: 64)

            // Text fields
            VStack(spacing: 10) {

                // Bank name — full width
                AccountField(
                    label: "Bank name",
                    placeholder: "e.g. Chase, Revolut…",
                    text: $draft.bankName,
                    keyboardType: .default
                )

                HStack(spacing: 10) {
                    // Last 4 digits
                    AccountField(
                        label: "Last 4 digits",
                        placeholder: "0000",
                        text: $draft.last4,
                        keyboardType: .numberPad,
                        filter: { String($0.filter(\.isNumber).prefix(4)) }
                    )

                    // Balance
                    AccountField(
                        label: "Balance (\(currency))",
                        placeholder: "0.00",
                        text: $draft.balance,
                        keyboardType: .decimalPad,
                        filter: { String($0.filter { $0.isNumber || $0 == "." }) }
                    )
                }
            }
            .padding(14)
            .background(Color.white)
        }
        .background(Color.white)
        .clipShape(.rect(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black.opacity(0.07), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.05), radius: 12, y: 2)
    }
}

// MARK: - Account text field

private struct AccountField: View {

    let label: String
    let placeholder: String
    @Binding var text: String
    let keyboardType: UIKeyboardType
    var filter: ((String) -> String)? = nil

    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label.uppercased())
                .font(.system(size: 9.5, weight: .bold))
                .tracking(0.8)
                .foregroundStyle(Color(hex: "#9A9A9A"))

            TextField(placeholder, text: $text)
                .font(.system(size: 14.5, weight: .semibold))
                .tracking(-0.2)
                .foregroundStyle(Color.budgiePrimary)
                .keyboardType(keyboardType)
                .focused($focused)
                .submitLabel(.next)
                .onChange(of: text) { _, newValue in
                    guard let filter else { return }
                    let filtered = filter(newValue)
                    if filtered != newValue { text = filtered }
                }
        }
        .padding(.horizontal, 13)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(hex: "#F5F5F5"))
        .clipShape(.rect(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    focused ? Color.budgiePrimary.opacity(0.35) : Color.black.opacity(0.08),
                    lineWidth: focused ? 1.5 : 1
                )
                .animation(.easeInOut(duration: 0.15), value: focused)
        }
    }
}

// MARK: - Dashed add-another button

private struct AddAccountDashedButton: View {

    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 8) {
                Image(systemName: "plus")
                    .font(.system(size: 12, weight: .semibold))
                Text("Add another account")
                    .font(.system(size: 14, weight: .semibold))
            }
            .foregroundStyle(Color(hex: "#AAAAAA"))
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .contentShape(Rectangle())
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        Color.black.opacity(0.12),
                        style: StrokeStyle(lineWidth: 1.5, dash: [6, 4])
                    )
            }
        }
        .buttonStyle(.plain)
    }
}
