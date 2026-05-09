import SwiftUI

/// Three tappable chips: Income / Expenses / Invest — matches the design's 3-column grid.
struct MetricChipsView: View {
    let account: Account
    let activeMetric: MetricType
    let currency: String
    let onSelect: (MetricType) -> Void

    var body: some View {
        HStack(spacing: 8) {
            ForEach(MetricType.allCases, id: \.self) { metric in
                MetricChip(
                    metric: metric,
                    account: account,
                    currency: currency,
                    isActive: activeMetric == metric,
                    onTap: { onSelect(metric) }
                )
            }
        }
    }
}

// MARK: - Single chip

private struct MetricChip: View {
    let metric: MetricType
    let account: Account
    let currency: String
    let isActive: Bool
    let onTap: () -> Void

    private var config: MetricConfig { .config(for: metric, account: account) }

    var body: some View {
        Button {
            onTap()
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                // Label + icon row
                HStack {
                    Text(metric.rawValue)
                        .font(.system(size: 10.5, weight: .semibold))
                        .foregroundStyle(isActive ? config.iconColor : Color.budgieSecondary)
                        .textCase(.uppercase)
                        .tracking(0.6)

                    Spacer(minLength: 0)

                    Image(systemName: config.symbolName)
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(config.iconColor)
                        .frame(width: 18, height: 18)
                        .background(isActive ? config.iconColor.opacity(0.18) : config.iconBg)
                        .clipShape(Circle())
                }

                // Amount row: currency code + number
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text(currency)
                        .font(.system(size: 9, weight: .semibold))
                        .foregroundStyle(isActive ? config.iconColor.opacity(0.65) : Color.budgieSecondary.opacity(0.7))
                        .textCase(.uppercase)
                        .tracking(0.6)
                        .offset(y: -2)

                    Text(config.prefix + config.value.integerFormatted)
                        .font(.system(size: 18, weight: .semibold).monospacedDigit())
                        .foregroundStyle(config.valueColor)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .tracking(-0.5)
                }
            }
            .padding(.horizontal, 11)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(isActive ? config.iconBg : Color.budgieCard)
            .clipShape(.rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isActive ? config.iconColor.opacity(0.3) : Color.budgieBorderMedium, lineWidth: 0.5)
            }
        }
        .buttonStyle(.plain)
        .animation(.spring(duration: 0.25), value: isActive)
        .accessibilityLabel("\(metric.rawValue): \(config.value.egpFormatted(currency: currency, signed: true))")
        .accessibilityAddTraits(isActive ? .isSelected : [])
    }
}

// MARK: - Metric config helper

private struct MetricConfig {
    let symbolName: String
    let iconColor: Color
    let iconBg: Color
    let valueColor: Color
    let value: Double
    let delta: Double
    let prefix: String

    static func config(for metric: MetricType, account: Account) -> MetricConfig {
        switch metric {
        case .income:
            return MetricConfig(
                symbolName: "arrow.down.right",
                iconColor: Color.budgiePositive,
                iconBg: Color.budgiePositiveTint,
                valueColor: Color.budgiePositive,
                value: account.income,
                delta: account.deltaIncome,
                prefix: "+"
            )
        case .expenses:
            return MetricConfig(
                symbolName: "arrow.up.right",
                iconColor: Color.budgieNegative,
                iconBg: Color.budgieNegativeTint,
                valueColor: Color.budgieNegative,
                value: account.expenses,
                delta: account.deltaExpenses,
                prefix: "\u{2212}"
            )
        case .investments:
            return MetricConfig(
                symbolName: "chart.line.uptrend.xyaxis",
                iconColor: Color(hex: "#2A508B"),
                iconBg: Color.budgieInvestTint,
                valueColor: Color.budgiePrimary,
                value: account.investments,
                delta: account.deltaInvestments,
                prefix: ""
            )
        }
    }
}
