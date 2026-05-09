import SwiftUI

struct PremiumPaywallView: View {

    @Binding var selectedCycle: BillingCycle
    let onUpgrade: () -> Void
    let onDismiss: () -> Void

    private let features: [(icon: String, title: String, subtitle: String)] = [
        ("chart.line.uptrend.xyaxis", "Advanced Analytics",    "Monthly trends, breakdowns & spending projections"),
        ("square.and.arrow.up",       "Export to CSV & PDF",   "Download your full financial history anytime"),
        ("creditcard.fill",           "Unlimited Accounts",    "Track savings, investments & more without limits"),
        ("globe",                     "Multi-Currency",        "Convert and track balances in any currency"),
        ("sparkles",                  "Smart Insights",        "AI-powered tips to optimise your spending"),
        ("person.fill.checkmark",     "Priority Support",      "Dedicated support with faster response times"),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                dragHandle

                headerSection
                    .padding(.top, 28)

                featuresCard
                    .padding(.top, 28)

                billingToggle
                    .padding(.top, 24)

                priceCard
                    .padding(.top, 14)

                upgradeCTA
                    .padding(.top, 22)

                footerLabel
                    .padding(.top, 10)
                    .padding(.bottom, 40)
            }
            .padding(.horizontal, 24)
        }
        .scrollIndicators(.hidden)
    }

    // MARK: - Drag handle

    private var dragHandle: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(Color.budgieBorderMedium)
            .frame(width: 36, height: 4)
            .padding(.top, 12)
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(spacing: 14) {
            // Layered crown badge
            ZStack {
                Circle()
                    .fill(Color.budgieAmber.opacity(0.07))
                    .frame(width: 80, height: 80)
                Circle()
                    .fill(Color.budgieAmber.opacity(0.12))
                    .frame(width: 62, height: 62)
                Image(systemName: "crown.fill")
                    .font(.system(size: 26, weight: .semibold))
                    .foregroundStyle(Color.budgieAmber)
            }

            VStack(spacing: 6) {
                HStack(spacing: 0) {
                    Text("budgie")
                        .font(.system(size: 13, weight: .bold, design: .serif).italic())
                        .foregroundStyle(Color.budgieAmber)
                        .tracking(0.3)
                    Text(" Premium")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(Color.budgieAmber)
                        .tracking(0.3)
                }

                Text("Your full financial picture,\nunlocked.")
                    .font(.system(size: 26, weight: .heavy))
                    .foregroundStyle(Color.budgiePrimary)
                    .tracking(-0.8)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Features card

    private var featuresCard: some View {
        VStack(spacing: 0) {
            ForEach(Array(features.enumerated()), id: \.offset) { idx, item in
                PaywallFeatureRow(
                    icon: item.icon,
                    title: item.title,
                    subtitle: item.subtitle,
                    isLast: idx == features.count - 1
                )
            }
        }
        .background(Color.budgieBackground)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
        .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
    }

    // MARK: - Billing toggle

    private var billingToggle: some View {
        HStack(spacing: 0) {
            ForEach(BillingCycle.allCases, id: \.self) { cycle in
                Button {
                    withAnimation(.spring(duration: 0.28)) {
                        selectedCycle = cycle
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text(cycle.rawValue)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(
                                selectedCycle == cycle ? Color.budgieCard : Color.budgieSecondary
                            )

                        if cycle == .annual {
                            Text("Save 30%")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(
                                    selectedCycle == .annual
                                        ? Color.budgieAmber
                                        : Color.budgieSecondary.opacity(0.55)
                                )
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2.5)
                                .background(
                                    selectedCycle == .annual
                                        ? Color.budgieAmber.opacity(0.22)
                                        : Color.clear
                                )
                                .clipShape(Capsule())
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        selectedCycle == cycle ? Color.budgiePrimary : Color.clear
                    )
                    .clipShape(.rect(cornerRadius: 14))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(
                    cycle == .annual
                        ? "\(cycle.rawValue), save 30%"
                        : cycle.rawValue
                )
                .accessibilityAddTraits(selectedCycle == cycle ? .isSelected : [])
            }
        }
        .padding(4)
        .background(Color.budgieBackground)
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.budgieBorderMedium, lineWidth: 0.5)
        }
    }

    // MARK: - Price card

    private var priceCard: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 5) {
                Text(selectedCycle == .monthly ? "Monthly" : "Annual · billed once")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.5)

                HStack(alignment: .lastTextBaseline, spacing: 3) {
                    Text(selectedCycle == .monthly ? "EGP 49" : "EGP 34")
                        .font(.system(size: 30, weight: .bold).monospacedDigit())
                        .foregroundStyle(Color.budgiePrimary)
                        .tracking(-1.0)
                    Text("/ mo")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(Color.budgieSecondary)
                }

                if selectedCycle == .annual {
                    Text("Billed as EGP 408 / year")
                        .font(.system(size: 11.5))
                        .foregroundStyle(Color.budgieSecondary)
                }
            }

            Spacer()

            if selectedCycle == .annual {
                VStack(spacing: 3) {
                    Text("BEST VALUE")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(Color.budgieAmber)
                        .tracking(0.6)
                    Text("Save EGP 180")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(Color.budgieAmber)
                        .tracking(-0.2)
                }
                .padding(.horizontal, 13)
                .padding(.vertical, 9)
                .background(Color.budgieAmber.opacity(0.1))
                .clipShape(.rect(cornerRadius: 13))
                .overlay {
                    RoundedRectangle(cornerRadius: 13)
                        .stroke(Color.budgieAmber.opacity(0.3), lineWidth: 0.5)
                }
                .transition(.opacity.combined(with: .scale(scale: 0.9, anchor: .trailing)))
            }
        }
        .padding(18)
        .background(Color.budgieCard)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
        .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
        .animation(.spring(duration: 0.28), value: selectedCycle)
    }

    // MARK: - Upgrade CTA

    private var upgradeCTA: some View {
        Button(action: onUpgrade) {
            Group {
                if selectedCycle == .monthly {
                    Text("Start Monthly — EGP 49/mo")
                } else {
                    Text("Start Annual — EGP 408/yr")
                }
            }
            .font(.system(size: 16, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.budgiePrimary)
            .clipShape(Capsule())
            .shadow(color: .black.opacity(0.2), radius: 14, y: 5)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            selectedCycle == .monthly
                ? "Start monthly premium, 49 Egyptian Pounds per month"
                : "Start annual premium, 408 Egyptian Pounds per year"
        )
    }

    // MARK: - Footer

    private var footerLabel: some View {
        Text("Cancel anytime · Restore purchase")
            .font(.system(size: 12))
            .foregroundStyle(Color.budgieTertiary)
    }
}

// MARK: - Feature row

private struct PaywallFeatureRow: View {
    let icon: String
    let title: String
    let subtitle: String
    var isLast: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.budgieAccent)
                    .frame(width: 38, height: 38)
                    .background(Color.budgieAccent.opacity(0.1))
                    .clipShape(.rect(cornerRadius: 11))

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14.5, weight: .semibold))
                        .foregroundStyle(Color.budgiePrimary)
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundStyle(Color.budgieSecondary)
                }

                Spacer(minLength: 0)

                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 19))
                    .foregroundStyle(Color.budgieAccent)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 13)

            if !isLast {
                Divider()
                    .padding(.leading, 14 + 38 + 14)
            }
        }
    }
}
