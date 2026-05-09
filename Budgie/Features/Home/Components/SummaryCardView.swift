import SwiftUI

/// Expense / Income / Investment summary panel rendered inside the bottom sheet.
struct SummaryCardView: View {
    let metric: MetricType
    let data: FinancialData
    let account: Account

    var body: some View {
        VStack(spacing: 0) {
            switch metric {
            case .expenses:  ExpensesSummaryView(data: data, account: account)
            case .income:    IncomeSummaryView(data: data, account: account)
            case .investments: InvestmentsSummaryView(data: data, account: account)
            }
        }
    }
}

// MARK: - Expenses

private struct ExpensesSummaryView: View {
    let data: FinancialData
    let account: Account

    var body: some View {
        VStack(spacing: 0) {
            SummaryKPICard(
                kpiLabel: "This month",
                kpiValue: "\u{2212}EGP \(Int(account.expenses).formatted(.number))",
                kpiColor: Color.budgieNegative,
                sideLabel: "vs. last",
                sideValue: account.deltaExpenses.pctFormatted(),
                sideColor: account.deltaExpenses <= 0 ? Color.budgiePositive : Color.budgieNegative
            )

            CollapsibleCardGroup(title: "Categories", count: data.expensesByCategory.count) {
                ForEach(Array(data.expensesByCategory.enumerated()), id: \.element.id) { idx, cat in
                    PremiumRowView(
                        category: cat.category,
                        label: cat.label,
                        subtitle: String(format: "%.1f%% of spend", cat.percentage),
                        rightText: (-cat.amount).egpFormatted(signed: true),
                        rightColor: Color.budgieNegative,
                        rightSubText: nil,
                        rightSubColor: nil,
                        isLast: idx == data.expensesByCategory.count - 1
                    )
                }
            }
        }
    }
}

// MARK: - Income

private struct IncomeSummaryView: View {
    let data: FinancialData
    let account: Account

    var body: some View {
        VStack(spacing: 0) {
            SummaryKPICard(
                kpiLabel: "Income · April",
                kpiValue: "+EGP \(Int(account.income).formatted(.number))",
                kpiColor: Color.budgiePositive,
                sideLabel: "Trend",
                sideValue: account.deltaIncome.pctFormatted(),
                sideColor: Color.budgiePositive
            )

            CollapsibleCardGroup(title: "Sources", count: data.incomeSources.count) {
                ForEach(Array(data.incomeSources.enumerated()), id: \.element.id) { idx, src in
                    PremiumRowView(
                        category: src.category,
                        label: src.label,
                        subtitle: src.dateLabel,
                        rightText: src.amount.egpFormatted(signed: true),
                        rightColor: Color.budgiePositive,
                        rightSubText: nil,
                        rightSubColor: nil,
                        isLast: idx == data.incomeSources.count - 1
                    )
                }
            }
        }
    }
}

// MARK: - Investments

private struct InvestmentsSummaryView: View {
    let data: FinancialData
    let account: Account

    var body: some View {
        VStack(spacing: 0) {
            SummaryKPICard(
                kpiLabel: "Portfolio value",
                kpiValue: "EGP \(Int(account.investments).formatted(.number))",
                kpiColor: Color.budgiePrimary,
                sideLabel: "YTD",
                sideValue: account.deltaInvestments.pctFormatted(),
                sideColor: account.deltaInvestments >= 0 ? Color.budgiePositive : Color.budgieNegative
            )

            CollapsibleCardGroup(title: "Holdings", count: data.investmentsList.count) {
                ForEach(Array(data.investmentsList.enumerated()), id: \.element.id) { idx, inv in
                    PremiumRowView(
                        category: inv.category,
                        label: inv.label,
                        subtitle: account.investments > 0
                            ? String(format: "%.1f%% allocation", inv.amount / account.investments * 100)
                            : nil,
                        rightText: inv.amount.egpFormatted(),
                        rightColor: Color.budgiePrimary,
                        rightSubText: inv.delta.pctFormatted(),
                        rightSubColor: inv.delta >= 0 ? Color.budgiePositive : Color.budgieNegative,
                        isLast: idx == data.investmentsList.count - 1
                    )
                }
            }
        }
    }
}

// MARK: - KPI header card

private struct SummaryKPICard: View {
    let kpiLabel: String
    let kpiValue: String
    let kpiColor: Color
    let sideLabel: String
    let sideValue: String
    let sideColor: Color

    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 6) {
                Text(kpiLabel)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)

                Text(kpiValue)
                    .font(.system(size: 30, weight: .bold).monospacedDigit())
                    .foregroundStyle(kpiColor)
                    .tracking(-1.2)
            }

            Spacer(minLength: 0)

            VStack(alignment: .trailing, spacing: 4) {
                Text(sideLabel)
                    .font(.system(size: 10.5, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.5)

                Text(sideValue)
                    .font(.system(size: 13, weight: .bold).monospacedDigit())
                    .foregroundStyle(sideColor)
            }
        }
        .padding(18)
        .background(Color.budgieCard)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
        .shadow(color: Color.black.opacity(0.03), radius: 10, y: 4)
    }
}

// MARK: - Collapsible card group

struct CollapsibleCardGroup<Content: View>: View {
    let title: String
    let count: Int
    @ViewBuilder let content: () -> Content

    @State private var isExpanded: Bool = true

    var body: some View {
        VStack(spacing: 0) {
            // Section header
            HStack {
                Text("\(title) · \(count)")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)

                Spacer()

                Button {
                    withAnimation(.spring(duration: 0.3)) { isExpanded.toggle() }
                } label: {
                    HStack(spacing: 4) {
                        Text(isExpanded ? "Collapse" : "Expand")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)

                        Image(systemName: "chevron.down")
                            .font(.system(size: 9, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                            .rotationEffect(.degrees(isExpanded ? 180 : 0))
                            .animation(.spring(duration: 0.3), value: isExpanded)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.budgieCard)
                    .clipShape(.rect(cornerRadius: 999))
                    .overlay {
                        RoundedRectangle(cornerRadius: 999)
                            .stroke(Color.budgieBorderMedium, lineWidth: 0.5)
                    }
                }
                .accessibilityLabel(isExpanded ? "Collapse \(title)" : "Expand \(title)")
            }
            .padding(.horizontal, 4)
            .padding(.top, 20)
            .padding(.bottom, 8)

            if isExpanded {
                VStack(spacing: 0) {
                    content()
                }
                .background(Color.budgieCard)
                .clipShape(.rect(cornerRadius: 22))
                .overlay {
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(Color.budgieBorder, lineWidth: 0.5)
                }
                .shadow(color: Color.black.opacity(0.03), radius: 10, y: 4)
                .transition(.opacity.combined(with: .scale(scale: 0.97, anchor: .top)))
            }
        }
    }
}
