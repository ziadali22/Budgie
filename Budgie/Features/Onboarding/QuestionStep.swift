import SwiftUI

struct QuestionStep: View {

    let question: OnboardingQuestion
    let selectedID: String?
    let onSelect: (String) -> Void
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 0) {

            // Header
            VStack(alignment: .leading, spacing: 8) {
                EyebrowLabel(text: question.eyebrow)

                Text(question.title)
                    .font(.system(size: 29, weight: .heavy))
                    .tracking(-1.1)
                    .foregroundStyle(Color.budgiePrimary)

                Text(question.subtitle)
                    .font(.system(size: 14.5))
                    .foregroundStyle(Color(hex: "#7A7A7A"))
                    .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 28)
            .padding(.bottom, 28)
            .onboardingEntrance(delay: 0)

            // Options
            VStack(spacing: 10) {
                ForEach(Array(question.options.enumerated()), id: \.offset) { idx, option in
                    QuestionOptionRow(
                        option: option,
                        isSelected: selectedID == option.id,
                        onTap: { onSelect(option.id) }
                    )
                    .onboardingEntrance(delay: Double(idx) * 0.07 + 0.12)
                }
            }
            .padding(.horizontal, 28)

            Spacer()

            DarkCTA(
                label: "Continue",
                enabled: selectedID != nil,
                action: onContinue
            )
            .padding(.horizontal, 28)
            .padding(.bottom, 40)
            .onboardingEntrance(delay: Double(question.options.count) * 0.07 + 0.26)
        }
    }
}

// MARK: - Option row

private struct QuestionOptionRow: View {

    let option: QuestionOption
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button {
            HapticFeedbackManager.shared.selection()
            onTap()
        } label: {
            HStack(spacing: 14) {

                // Icon tile
                Image(systemName: option.symbolName)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(isSelected ? .white : option.accentColor)
                    .frame(width: 40, height: 40)
                    .background(isSelected ? Color.white.opacity(0.15) : option.tintColor)
                    .clipShape(.rect(cornerRadius: 12))

                // Title
                Text(option.title)
                    .font(.system(size: 14.5, weight: .semibold))
                    .foregroundStyle(isSelected ? .white : Color.budgiePrimary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)

                // Radio indicator
                ZStack {
                    Circle()
                        .stroke(
                            isSelected ? Color.white.opacity(0.55) : Color.black.opacity(0.15),
                            lineWidth: 1.5
                        )
                        .frame(width: 22, height: 22)
                    if isSelected {
                        Circle()
                            .fill(.white)
                            .frame(width: 10, height: 10)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(isSelected ? Color.budgiePrimary : Color.white)
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                if !isSelected {
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.black.opacity(0.07), lineWidth: 1)
                }
            }
            .shadow(
                color: isSelected ? Color.budgiePrimary.opacity(0.2) : Color.black.opacity(0.05),
                radius: isSelected ? 12 : 6,
                y: isSelected ? 5 : 2
            )
        }
        .buttonStyle(.plain)
        .animation(.spring(duration: 0.22), value: isSelected)
        .accessibilityLabel(option.title)
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }
}
