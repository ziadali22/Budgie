import SwiftUI

// MARK: - Scanning / calculating animation shown after account setup

struct OnboardingScanningAnimation: View {
    let onComplete: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var titleVisible = false
    @State private var revealedCount = 0
    @State private var isComplete = false

    private let items: [SummaryItem] = [
        SummaryItem(icon: "person.fill",            label: "Your profile created"),
        SummaryItem(icon: "lock.shield.fill",        label: "Data encrypted & secured"),
        SummaryItem(icon: "creditcard.fill",         label: "Accounts configured"),
        SummaryItem(icon: "chart.bar.fill",          label: "Spending categories set up"),
        SummaryItem(icon: "bell.badge.fill",         label: "Smart alerts enabled"),
        SummaryItem(icon: "checkmark.seal.fill",     label: "Everything looks great"),
    ]

    var body: some View {
        ZStack {
            OnboardingLightBackground()

            VStack(alignment: .leading, spacing: 0) {
                Spacer().frame(height: 72)

                headerSection
                    .padding(.horizontal, 28)

                Spacer().frame(height: 44)

                itemList
                    .padding(.horizontal, 28)

                Spacer()

                progressSection
                    .padding(.horizontal, 28)
                    .padding(.bottom, 56)
            }
        }
        .task { await runSequence() }
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            EyebrowLabel(text: isComplete ? "Complete" : "Getting ready")
                .animation(.none, value: isComplete)

            Text(isComplete ? "You're all set" : "Setting up\nBudgie")
                .font(.system(size: 32, weight: .heavy))
                .tracking(-1.1)
                .foregroundStyle(Color.budgiePrimary)
                .contentTransition(.opacity)
                .animation(
                    reduceMotion ? .none : .spring(response: 0.5, dampingFraction: 0.82),
                    value: isComplete
                )

            Text(isComplete ? "Ready to manage your money" : "Personalising your experience")
                .font(.system(size: 14.5))
                .foregroundStyle(Color(hex: "#7A7A7A"))
                .padding(.top, 2)
                .contentTransition(.opacity)
                .animation(
                    reduceMotion ? .none : .easeInOut(duration: 0.3).delay(0.06),
                    value: isComplete
                )
        }
        .opacity(titleVisible ? 1 : 0)
        .offset(y: titleVisible ? 0 : 18)
        .animation(
            reduceMotion ? .none : .spring(response: 0.52, dampingFraction: 0.82),
            value: titleVisible
        )
    }

    // MARK: - Item list

    private var itemList: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                SummaryRowView(
                    icon: item.icon,
                    label: item.label,
                    isRevealed: index < revealedCount,
                    reduceMotion: reduceMotion
                )
                .padding(.vertical, 11)
            }
        }
    }

    // MARK: - Progress bar

    private var progressSection: some View {
        let fraction = items.isEmpty ? 1.0 : Double(revealedCount) / Double(items.count)
        return VStack(alignment: .leading, spacing: 8) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.black.opacity(0.08))
                    Capsule()
                        .fill(Color.budgiePrimary)
                        .frame(width: geo.size.width * fraction)
                        .animation(
                            reduceMotion ? .none : .spring(response: 0.5, dampingFraction: 0.82),
                            value: revealedCount
                        )
                }
            }
            .frame(height: 3)

            Text("\(revealedCount) of \(items.count) complete")
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Color(hex: "#AAAAAA"))
        }
    }

    // MARK: - Sequence

    private func runSequence() async {
        try? await Task.sleep(for: .milliseconds(280))
        withAnimation { titleVisible = true }

        if reduceMotion {
            revealedCount = items.count
            try? await Task.sleep(for: .milliseconds(600))
            withAnimation { isComplete = true }
            try? await Task.sleep(for: .milliseconds(900))
            onComplete()
            return
        }

        try? await Task.sleep(for: .milliseconds(520))
        for i in 1...max(1, items.count) {
            withAnimation(.spring(response: 0.48, dampingFraction: 0.72)) {
                revealedCount = i
            }
            HapticFeedbackManager.shared.selection()
            if i < items.count {
                try? await Task.sleep(for: .milliseconds(410))
            }
        }

        try? await Task.sleep(for: .milliseconds(700))
        withAnimation(.spring(response: 0.45, dampingFraction: 0.82)) {
            isComplete = true
        }
        HapticFeedbackManager.shared.medium()

        try? await Task.sleep(for: .milliseconds(1500))
        onComplete()
    }
}

// MARK: - SummaryItem

private struct SummaryItem: Identifiable {
    let id = UUID()
    let icon: String
    let label: String
}

// MARK: - SummaryRowView

private struct SummaryRowView: View {
    let icon: String
    let label: String
    let isRevealed: Bool
    let reduceMotion: Bool

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(isRevealed ? Color.budgiePrimary : Color.black.opacity(0.05))
                    .frame(width: 40, height: 40)

                Image(systemName: isRevealed ? "checkmark" : icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(isRevealed ? .white : Color(hex: "#BBBBBB"))
                    .contentTransition(.symbolEffect(.replace.offUp))
            }
            .scaleEffect(isRevealed ? 1 : 0.78)
            .animation(
                reduceMotion ? .none : .spring(response: 0.38, dampingFraction: 0.55),
                value: isRevealed
            )

            Text(label)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(isRevealed ? Color.budgiePrimary : Color(hex: "#BBBBBB"))
                .animation(
                    reduceMotion ? .none : .easeInOut(duration: 0.25),
                    value: isRevealed
                )
        }
        .opacity(isRevealed ? 1 : 0.5)
        .offset(x: isRevealed ? 0 : 14)
        .animation(
            reduceMotion ? .none : .spring(response: 0.48, dampingFraction: 0.75),
            value: isRevealed
        )
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(isRevealed ? "\(label), complete" : "\(label), pending")
    }
}

#Preview {
    OnboardingScanningAnimation { }
}
