import SwiftUI

// MARK: - Home hero card (InsightNetWorthCard layout with account switching)

struct HomeHeroCard: View {

    let account: Account
    let currency: String
    let onSwitchTap: () -> Void

    var body: some View {
        VStack(spacing: 0) {

            // Top section: balance info (left) + switch button (right)
            HStack(alignment: .top) {
                balanceInfo
                Spacer(minLength: 8)
                switchButton
            }
            .padding(18)

            Divider().padding(.horizontal, 18)

            // Three-column stats
            HStack(spacing: 0) {
                HeroStatColumn(
                    label: "Income",
                    value: account.income,
                    color: Color.budgiePositive,
                    currency: currency
                )
                Rectangle()
                    .fill(Color.budgieBorder)
                    .frame(width: 0.5, height: 30)
                HeroStatColumn(
                    label: "Expenses",
                    value: account.expenses,
                    color: Color.budgieNegative,
                    currency: currency
                )
                Rectangle()
                    .fill(Color.budgieBorder)
                    .frame(width: 0.5, height: 30)
                HeroStatColumn(
                    label: "Invested",
                    value: account.investments,
                    color: Color.budgieInvestColor,
                    currency: currency
                )
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
        .background(Color.budgieCard)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
        .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
    }

    // MARK: - Balance info (left column)

    private var balanceInfo: some View {
        VStack(alignment: .leading, spacing: 6) {
            // Eyebrow: amber dot + account name + month
            HStack(spacing: 5) {
                Circle()
                    .fill(Color.budgieAmber)
                    .frame(width: 5, height: 5)
                Text("\(account.shortName) · \(monthYear)")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)
            }

            // Balance — same large typography as InsightNetWorthCard
            HStack(alignment: .lastTextBaseline, spacing: 4) {
                Text(currency)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary.opacity(0.7))
                    .offset(y: -6)
                Text(Swift.abs(account.balance).integerFormatted)
                    .font(.system(size: 36, weight: .bold).monospacedDigit())
                    .foregroundStyle(Color.budgiePrimary)
                    .tracking(-1.4)
                Text(".\(Swift.abs(account.balance).decimalPart)")
                    .font(.system(size: 18, weight: .semibold).monospacedDigit())
                    .foregroundStyle(Color.budgieSecondary)
                    .offset(y: -4)
            }
            .accessibilityLabel("Balance: \(account.balance.egpFormatted(currency: currency))")

//            DeltaChip(delta: account.deltaBalance, style: .balance)
        }
    }

    // MARK: - Switch button (top-right)

    private var switchButton: some View {
        Button(action: onSwitchTap) {
            HStack(spacing: 4) {
                Text(account.shortName)
                    .font(.system(size: 11.5, weight: .semibold))
                    .lineLimit(1)
                Image(systemName: "chevron.down")
                    .font(.system(size: 9, weight: .bold))
            }
            .foregroundStyle(Color.budgiePrimary)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.budgiePrimary.opacity(0.07))
            .clipShape(Capsule())
            .overlay {
                Capsule().stroke(Color.budgiePrimary.opacity(0.12), lineWidth: 0.5)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Switch account, currently \(account.name)")
        .accessibilityHint("Opens account picker")
    }

    private var monthYear: String {
        Date.now.formatted(.dateTime.month(.wide).year())
    }
}

// MARK: - Stat column

private struct HeroStatColumn: View {

    let label: String
    let value: Double
    let color: Color
    let currency: String

    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.system(size: 10.5, weight: .semibold))
                .foregroundStyle(Color.budgieSecondary)
                .textCase(.uppercase)
                .tracking(0.4)
            Text("\(currency) \(value.integerFormatted)")
                .font(.system(size: 13, weight: .bold).monospacedDigit())
                .foregroundStyle(color)
                .tracking(-0.3)
                .minimumScaleFactor(0.75)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Delta chip (shared — also used by InsightView)

enum DeltaChipStyle { case balance, metric }

struct DeltaChip: View {
    let delta: Double
    var style: DeltaChipStyle = .balance

    private var isPositive: Bool { delta >= 0 }
    private var bg: Color { isPositive ? Color.budgiePositiveTint : Color.budgieNegativeTint }
    private var fg: Color { isPositive ? Color.budgiePositive : Color.budgieNegative }
    private var arrowName: String { isPositive ? "arrow.up.right" : "arrow.down.right" }

    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: arrowName)
                .font(.system(size: 8, weight: .bold))
            Text(delta.pctFormatted())
                .font(.system(size: style == .balance ? 11.5 : 10, weight: .semibold).monospacedDigit())
                .tracking(0.1)
        }
        .foregroundStyle(fg)
        .padding(.horizontal, 6)
        .padding(.vertical, 2)
        .background(bg)
        .clipShape(.rect(cornerRadius: 5))
        .accessibilityLabel("\(isPositive ? "up" : "down") \(Swift.abs(delta).pctFormatted()) versus last month")
    }
}
