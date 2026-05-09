import SwiftUI

struct ProfileStep: View {
    @Bindable var formData: OnboardingFormData
    let onContinue: () -> Void

    @FocusState private var nameFocused: Bool
    @State private var showCurrencyPicker = false

    private var canContinue: Bool { !formData.userName.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 8) {
                    EyebrowLabel(text: "Profile")
                    Text("Let's personalise\nyour experience.")
                        .font(.system(size: 29, weight: .heavy))
                        .tracking(-1.1)
                        .foregroundStyle(Color.budgiePrimary)
                    Text("How should we address you?")
                        .font(.system(size: 14.5))
                        .foregroundStyle(Color(hex: "#7A7A7A"))
                        .padding(.top, 4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 28)
                .padding(.bottom, 28)

                VStack(spacing: 14) {
                    ProfileNameField(
                        userName: $formData.userName,
                        nameFocused: _nameFocused,
                        onSubmit: { if canContinue { onContinue() } }
                    )
                    CurrencySelectionRow(currency: formData.currency) {
                        HapticFeedbackManager.shared.light()
                        showCurrencyPicker = true
                    }
                }
                .padding(.horizontal, 28)
            }
            .onboardingEntrance(delay: 0.0)

            Spacer()

            DarkCTA(label: "Continue", enabled: canContinue, action: onContinue)
                .padding(.horizontal, 28)
                .padding(.bottom, 40)
                .onboardingEntrance(delay: 0.28)
        }
        .onAppear { nameFocused = true }
        .sheet(isPresented: $showCurrencyPicker) {
            CurrencyPickerSheet(currency: $formData.currency)
        }
    }
}

private struct ProfileNameField: View {
    @Binding var userName: String
    @FocusState var nameFocused: Bool
    let onSubmit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Your name".uppercased())
                .font(.system(size: 10.5, weight: .bold))
                .tracking(0.8)
                .foregroundStyle(Color(hex: "#9A9A9A"))

            TextField("e.g. Ziad", text: $userName)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.budgiePrimary)
                .focused($nameFocused)
                .submitLabel(.continue)
                .onSubmit(onSubmit)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
        .background(Color(hex: "#FAFAFA"))
        .clipShape(.rect(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    nameFocused ? Color.budgiePrimary.opacity(0.4) : Color.black.opacity(0.07),
                    lineWidth: nameFocused ? 1.5 : 1
                )
                .animation(.easeInOut(duration: 0.15), value: nameFocused)
        }
    }
}

private struct CurrencySelectionRow: View {
    let currency: String
    let onTap: () -> Void

    private var currencyName: String {
        Locale.current.localizedString(forCurrencyCode: currency) ?? currency
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Primary currency".uppercased())
                .font(.system(size: 10.5, weight: .bold))
                .tracking(0.8)
                .foregroundStyle(Color(hex: "#9A9A9A"))

            Button(action: onTap) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(currency)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                        Text(currencyName)
                            .font(.system(size: 13))
                            .foregroundStyle(Color(hex: "#7A7A7A"))
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Color(hex: "#AAAAAA"))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 13)
                .background(Color(hex: "#FAFAFA"))
                .clipShape(.rect(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.black.opacity(0.07), lineWidth: 1)
                }
            }
            .buttonStyle(.plain)
        }
    }
}
