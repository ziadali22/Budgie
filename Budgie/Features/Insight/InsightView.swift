import SwiftUI

// MARK: - Root view

struct InsightView: View {

    @State private var viewModel: InsightViewModel
    @State private var animateBars = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(viewModel: InsightViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            Color.budgieBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    TabScreenHeader(title: "Insight")

                    InsightNetWorthCard(viewModel: viewModel)
                        .padding(.top, 4)

                    InsightMonthlyCard(viewModel: viewModel)
                        .padding(.top, 20)

                    if viewModel.hasSpendingData {
                        InsightSpendingCard(
                            categories: viewModel.data.expensesByCategory,
                            currency: viewModel.currency,
                            animateBars: animateBars,
                            reduceMotion: reduceMotion
                        )
                        .padding(.top, 20)
                    } else {
                        InsightEmptySection(
                            icon: "cart.fill",
                            title: "No Spending Data",
                            message: "Add some expense transactions to see your category breakdown."
                        )
                        .padding(.top, 20)
                    }

                    InsightPortfolioCard(viewModel: viewModel)
                        .padding(.top, 20)

                    if viewModel.hasIncomeData {
                        InsightIncomeCard(viewModel: viewModel)
                            .padding(.top, 20)
                    }

                    InsightPremiumTeaser()
                        .padding(.top, 20)

                    Spacer().frame(height: 110)
                }
                .padding(.horizontal, 20)
            }
            .scrollIndicators(.hidden)
        }
        .navigationBarHidden(true)
        .onAppear {
            viewModel.reload()
            guard !reduceMotion else { return }
            withAnimation(.spring(duration: 0.8, bounce: 0.15).delay(0.2)) {
                animateBars = true
            }
        }
        .sheet(item: $viewModel.investmentBeingUpdated) { inv in
            UpdateInvestmentValueSheet(
                investment: inv,
                currency: viewModel.currency,
                onUpdate: { newAmount in
                    viewModel.updateInvestmentValue(id: inv.id, newAmount: newAmount)
                },
                onDismiss: { viewModel.investmentBeingUpdated = nil }
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.hidden)
            .presentationCornerRadius(28)
            .presentationBackground(Color.budgieCard)
        }
    }
}

// MARK: - Net worth hero card

private struct InsightNetWorthCard: View {

    let viewModel: InsightViewModel

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Net Worth · \(monthYear)")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                        .textCase(.uppercase)
                        .tracking(0.6)

                    HStack(alignment: .lastTextBaseline, spacing: 4) {
                        Text(viewModel.currency)
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Color.budgieSecondary.opacity(0.7))
                            .offset(y: -6)
                        Text(viewModel.netWorth.integerFormatted)
                            .font(.system(size: 36, weight: .bold).monospacedDigit())
                            .foregroundStyle(Color.budgiePrimary)
                            .tracking(-1.4)
                        Text(".\(viewModel.netWorth.decimalPart)")
                            .font(.system(size: 18, weight: .semibold).monospacedDigit())
                            .foregroundStyle(Color.budgieSecondary)
                            .offset(y: -4)
                    }
                }

                Spacer(minLength: 8)

                DeltaChip(delta: viewModel.netWorthDelta, style: .balance)
            }
            .padding(18)

            Divider().padding(.horizontal, 18)

            // Three-column quick stats
            HStack {
                InsightStatColumn(label: "Income", value: viewModel.totalIncome, color: Color.budgiePositive, currency: viewModel.currency)
                InsightDivider()
                InsightStatColumn(label: "Expenses", value: viewModel.totalExpenses, color: Color.budgieNegative, currency: viewModel.currency)
                InsightDivider()
                InsightStatColumn(label: "Invested", value: viewModel.totalInvestments, color: Color.budgieInvestColor, currency: viewModel.currency)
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

    private var monthYear: String {
        Date.now.formatted(.dateTime.month(.wide).year())
    }
}

// MARK: - Stat column

private struct InsightStatColumn: View {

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

// MARK: - Vertical divider

private struct InsightDivider: View {
    var body: some View {
        Rectangle()
            .fill(Color.budgieBorder)
            .frame(width: 0.5, height: 30)
    }
}

// MARK: - Monthly scorecard

private struct InsightMonthlyCard: View {

    let viewModel: InsightViewModel

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Monthly Score")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)
                Spacer()
                SavingsRateBadge(rate: viewModel.savingsRate)
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 10)

            HStack(spacing: 10) {
                InsightScoreCard(
                    label: "Income",
                    icon: "arrow.down.circle.fill",
                    value: viewModel.totalIncome,
                    delta: viewModel.deltaIncome,
                    accentColor: Color.budgiePositive,
                    tintColor: Color.budgiePositiveTint,
                    currency: viewModel.currency
                )
                InsightScoreCard(
                    label: "Expenses",
                    icon: "arrow.up.circle.fill",
                    value: viewModel.totalExpenses,
                    delta: viewModel.deltaExpenses,
                    accentColor: Color.budgieNegative,
                    tintColor: Color.budgieNegativeTint,
                    currency: viewModel.currency
                )
            }

            // Net cash flow row
            HStack {
                Text("Net cash flow")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)
                Spacer()
                Text(viewModel.netCashFlow.egpFormatted(currency: viewModel.currency, signed: true))
                    .font(.system(size: 14, weight: .bold).monospacedDigit())
                    .foregroundStyle(
                        viewModel.netCashFlow >= 0 ? Color.budgiePositive : Color.budgieNegative
                    )
                    .tracking(-0.3)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .background(Color.budgieCard)
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Color.budgieBorder, lineWidth: 0.5)
            }
            .padding(.top, 10)
        }
    }
}

// MARK: - Savings rate badge

private struct SavingsRateBadge: View {

    let rate: Double

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "arrow.up.right")
                .font(.system(size: 9, weight: .bold))
            Text(String(format: "%.1f%% saved", rate))
                .font(.system(size: 11, weight: .bold).monospacedDigit())
        }
        .foregroundStyle(Color.budgiePositive)
        .padding(.horizontal, 9)
        .padding(.vertical, 4)
        .background(Color.budgiePositiveTint)
        .clipShape(Capsule())
    }
}

// MARK: - Score card (income / expenses)

private struct InsightScoreCard: View {

    let label: String
    let icon: String
    let value: Double
    let delta: Double
    let accentColor: Color
    let tintColor: Color
    let currency: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(accentColor)
                Text(label)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
            }

            Text("\(currency) \(value.integerFormatted)")
                .font(.system(size: 20, weight: .bold).monospacedDigit())
                .foregroundStyle(Color.budgiePrimary)
                .tracking(-0.6)
                .minimumScaleFactor(0.75)
                .lineLimit(1)

            if delta != 0 {
                DeltaChip(delta: delta, style: .metric)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tintColor.opacity(0.5))
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(accentColor.opacity(0.15), lineWidth: 0.5)
        }
    }
}

// MARK: - Spending breakdown

private struct InsightSpendingCard: View {

    let categories: [ExpenseCategory]
    let currency: String
    let animateBars: Bool
    let reduceMotion: Bool

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Spending by Category")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)
                Spacer()
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 10)

            VStack(spacing: 0) {
                ForEach(Array(categories.enumerated()), id: \.element.id) { idx, cat in
                    SpendingCategoryRow(
                        category: cat,
                        currency: currency,
                        animateBars: animateBars,
                        reduceMotion: reduceMotion,
                        delay: Double(idx) * 0.07,
                        isLast: idx == categories.count - 1
                    )
                }
            }
            .background(Color.budgieCard)
            .clipShape(.rect(cornerRadius: 22))
            .overlay {
                RoundedRectangle(cornerRadius: 22)
                    .stroke(Color.budgieBorder, lineWidth: 0.5)
            }
            .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
        }
    }
}

// MARK: - Spending category row

private struct SpendingCategoryRow: View {

    let category: ExpenseCategory
    let currency: String
    let animateBars: Bool
    let reduceMotion: Bool
    let delay: Double
    let isLast: Bool

    private var barProgress: Double { category.percentage / 100 }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                CategoryTileView(category: category.category)

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(category.label)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                        Spacer()
                        Text((-category.amount).egpFormatted(currency: currency, signed: true))
                            .font(.system(size: 13.5, weight: .semibold).monospacedDigit())
                            .foregroundStyle(Color.budgieNegative)
                            .tracking(-0.2)
                    }

                    HStack(spacing: 6) {
                        SpendingProgressBar(
                            progress: reduceMotion ? barProgress : (animateBars ? barProgress : 0.01),
                            delay: reduceMotion ? 0 : delay
                        )

                        Text(String(format: "%.1f%%", category.percentage))
                            .font(.system(size: 10.5, weight: .semibold).monospacedDigit())
                            .foregroundStyle(Color.budgieSecondary)
                            .frame(width: 38, alignment: .trailing)
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(category.label): \(currency) \(category.amount.integerFormatted), \(String(format: "%.1f", category.percentage)) percent of spending")

            if !isLast {
                Divider().padding(.leading, 14 + 40 + 12)
            }
        }
        .background(Color.budgieCard)
    }
}

// MARK: - Spending progress bar (GeometryReader-free via scaleEffect)

private struct SpendingProgressBar: View {

    let progress: Double
    let delay: Double

    var body: some View {
        ZStack(alignment: .leading) {
            Capsule().fill(Color.budgieBackground).frame(height: 5)
            Capsule().fill(Color.budgieNegative.opacity(0.75)).frame(height: 5)
                .scaleEffect(x: max(progress, 0.01), anchor: .leading)
                .animation(.spring(duration: 0.65, bounce: 0.1).delay(delay), value: progress)
        }
    }
}

// MARK: - Portfolio card

private struct InsightPortfolioCard: View {

    let viewModel: InsightViewModel

    var body: some View {
        CollapsibleCardGroup(
            title: "Portfolio",
            count: viewModel.data.investmentsList.count
        ) {
            if viewModel.data.investmentsList.isEmpty {
                HStack(spacing: 12) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color(hex: "#2A508B"))
                        .frame(width: 40, height: 40)
                        .background(Color.budgieInvestTint)
                        .clipShape(.rect(cornerRadius: 12))

                    VStack(alignment: .leading, spacing: 3) {
                        Text("No investments yet")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                        Text("Add one using the + button on the Home tab")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(Color.budgieSecondary)
                    }

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 16)
                .background(Color.budgieCard)
            } else {
                ForEach(Array(viewModel.data.investmentsList.enumerated()), id: \.element.id) { idx, inv in
                    Button {
                        viewModel.investmentBeingUpdated = inv
                    } label: {
                        HStack(spacing: 0) {
                            PremiumRowView(
                                category: inv.category,
                                tileStyle: inv.tileStyle,
                                label: inv.label,
                                subtitle: viewModel.totalInvestments > 0
                                    ? String(format: "%.1f%% allocation", inv.amount / viewModel.totalInvestments * 100)
                                    : nil,
                                rightText: inv.amount.egpFormatted(currency: viewModel.currency),
                                rightColor: Color.budgiePrimary,
                                rightSubText: inv.delta.pctFormatted(),
                                rightSubColor: inv.delta >= 0 ? Color.budgiePositive : Color.budgieNegative,
                                isLast: idx == viewModel.data.investmentsList.count - 1
                            )

                            Image(systemName: "pencil")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundStyle(Color.budgieSecondary.opacity(0.45))
                                .padding(.trailing, 14)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

// MARK: - Income card

private struct InsightIncomeCard: View {

    let viewModel: InsightViewModel

    var body: some View {
        CollapsibleCardGroup(
            title: "Income Sources",
            count: viewModel.data.incomeSources.count
        ) {
            ForEach(Array(viewModel.data.incomeSources.enumerated()), id: \.element.id) { idx, src in
                PremiumRowView(
                    category: src.category,
                    tileStyle: src.tileStyle,
                    label: src.label,
                    subtitle: src.dateLabel,
                    rightText: src.amount.egpFormatted(currency: viewModel.currency, signed: true),
                    rightColor: Color.budgiePositive,
                    rightSubText: nil,
                    rightSubColor: nil,
                    isLast: idx == viewModel.data.incomeSources.count - 1
                )
            }
        }
    }
}

// MARK: - Empty section placeholder

private struct InsightEmptySection: View {

    let icon: String
    let title: String
    let message: String

    var body: some View {
        ContentUnavailableView(
            title,
            systemImage: icon,
            description: Text(message)
        )
    }
}

// MARK: - Premium teaser

private struct InsightPremiumTeaser: View {

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.budgieAmber.opacity(0.14))
                    .frame(width: 46, height: 46)
                Image(systemName: "sparkles")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.budgieAmber)
            }

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text("AI Insights")
                        .font(.system(size: 14.5, weight: .semibold))
                        .foregroundStyle(Color.budgiePrimary)
                    Text("PREMIUM")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(Color.budgieAmber)
                        .tracking(0.5)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(Color.budgieAmber.opacity(0.12))
                        .clipShape(Capsule())
                }
                Text("Personalised tips and 6-month spending forecasts")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Color.budgieSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 4)

            Image(systemName: "lock.fill")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color.budgieAmber.opacity(0.7))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.budgieAmber.opacity(0.06))
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.budgieAmber.opacity(0.28), lineWidth: 1)
        }
        .accessibilityLabel("AI Insights is a premium feature. Unlock for personalised tips and forecasts.")
    }
}

// MARK: - Update investment value sheet

struct UpdateInvestmentValueSheet: View {

    let investment: Investment
    let currency: String
    let onUpdate: (Double) -> Void
    let onDismiss: () -> Void

    @State private var amountText: String = ""
    @FocusState private var amountFocused: Bool

    private let themeColor = Color(hex: "#2A508B")
    private let themeTint = Color.budgieInvestTint

    private var newAmount: Double? { Double(amountText) }

    private var diff: Double? {
        guard let new = newAmount else { return nil }
        return new - investment.amount
    }

    private var diffPct: Double? {
        guard let d = diff, investment.amount > 0 else { return nil }
        return (d / investment.amount) * 100
    }

    private var canSubmit: Bool {
        guard let val = newAmount else { return false }
        return val > 0 && val != investment.amount
    }

    var body: some View {
        VStack(spacing: 0) {
            topHeader

            ScrollView {
                VStack(spacing: 20) {
                    currentValueRow
                    amountSection
                    if let d = diff, let pct = diffPct {
                        diffRow(diff: d, pct: pct)
                            .transition(.opacity.combined(with: .scale(scale: 0.97)))
                    }
                    updateButton
                        .padding(.bottom, 8)
                }
                .padding(.top, 20)
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
                .animation(.spring(duration: 0.25), value: diff != nil)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .frame(maxWidth: .infinity)
        .simultaneousGesture(TapGesture().onEnded { amountFocused = false })
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { amountFocused = false }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(themeColor)
            }
        }
        .onAppear { amountFocused = true }
    }

    // MARK: - Header

    private var topHeader: some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.budgieBorderMedium)
                .frame(width: 36, height: 4)
                .padding(.top, 12)

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("Update Value")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(Color.budgiePrimary)
                        .tracking(-0.5)
                    Text(investment.label)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(themeColor)
                }
                Spacer()
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(themeColor)
                    .frame(width: 40, height: 40)
                    .background(themeTint)
                    .clipShape(Circle())
                    .overlay { Circle().stroke(themeColor.opacity(0.2), lineWidth: 1) }
                Button { onDismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(Color.budgieSecondary)
                        .frame(width: 34, height: 34)
                        .background(Color.budgieWarmCream)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .padding(.leading, 8)
                .accessibilityLabel("Close")
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 18)

            Divider()
        }
        .background(Color.budgieCard)
    }

    // MARK: - Current value

    private var currentValueRow: some View {
        HStack {
            Text("Current Value")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(Color.budgieSecondary)
            Spacer()
            Text(investment.amount.egpFormatted(currency: currency))
                .font(.system(size: 14, weight: .bold).monospacedDigit())
                .foregroundStyle(Color.budgiePrimary)
                .tracking(-0.3)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.budgieCard)
        .clipShape(.rect(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
    }

    // MARK: - New value input

    private var amountSection: some View {
        ZStack {
            TextField("", text: $amountText)
                .keyboardType(.decimalPad)
                .focused($amountFocused)
                .opacity(0)
                .frame(height: 1)

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(currency)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .tracking(0.4)
                    .offset(y: -10)

                Text(amountText.isEmpty ? "0" : amountText)
                    .font(.system(size: 52, weight: .bold).monospacedDigit())
                    .foregroundStyle(amountText.isEmpty ? Color.budgieTertiary : themeColor)
                    .tracking(-2)
                    .lineLimit(1)
                    .minimumScaleFactor(0.4)
                    .contentTransition(.numericText())
                    .animation(.spring(duration: 0.2), value: amountText)
            }
        }
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity)
        .background(themeTint.opacity(0.5))
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(
                    amountFocused ? themeColor.opacity(0.5) : Color.budgieBorder,
                    lineWidth: 1
                )
                .animation(.easeInOut(duration: 0.2), value: amountFocused)
        }
        .onTapGesture { amountFocused = true }
        .accessibilityLabel("New value in \(currency)")
    }

    // MARK: - Gain / loss row

    @ViewBuilder
    private func diffRow(diff: Double, pct: Double) -> some View {
        let isGain = diff >= 0
        let color: Color = isGain ? .budgiePositive : .budgieNegative
        let tint: Color  = isGain ? .budgiePositiveTint : .budgieNegativeTint
        let icon = isGain ? "arrow.up.right" : "arrow.down.right"
        let label = isGain ? "Gain" : "Loss"

        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(color)
                .frame(width: 36, height: 36)
                .background(tint)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.5)
                Text(diff.egpFormatted(currency: currency, signed: true))
                    .font(.system(size: 15, weight: .bold).monospacedDigit())
                    .foregroundStyle(color)
                    .tracking(-0.3)
            }

            Spacer()

            Text(pct.pctFormatted())
                .font(.system(size: 18, weight: .bold).monospacedDigit())
                .foregroundStyle(color)
                .tracking(-0.5)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(tint.opacity(0.5))
        .clipShape(.rect(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(color.opacity(0.2), lineWidth: 0.5)
        }
    }

    // MARK: - Update button

    private var updateButton: some View {
        Button {
            guard let amount = newAmount else { return }
            onUpdate(amount)
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "checkmark")
                    .font(.system(size: 14, weight: .bold))
                Text("Update Value")
                    .font(.system(size: 16, weight: .semibold))
                    .tracking(-0.3)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(canSubmit ? themeColor : Color.budgieSecondary.opacity(0.25))
            .clipShape(.rect(cornerRadius: 16))
            .animation(.spring(duration: 0.2), value: canSubmit)
        }
        .buttonStyle(.plain)
        .disabled(!canSubmit)
        .accessibilityLabel("Update investment value")
    }
}
