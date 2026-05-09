import SwiftUI

struct HomeView: View {

    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            // Full-screen warm background
            Color.budgieBackground.ignoresSafeArea()

            // Single scrollable column
            ScrollView {
                VStack(spacing: 0) {
                    topSection
                    contentSection
                }
            }
            .scrollIndicators(.hidden)
            .ignoresSafeArea(edges: .top)

            // FAB — bottom-right above tab bar
            FABButton(onTap: viewModel.openAddAction)
                .padding(.trailing, 24)
                .padding(.bottom, 110)
        }
        .onAppear { viewModel.reload() }
        .sheet(isPresented: $viewModel.isAccountPickerPresented) {
            AccountPickerSheetView(
                accounts: viewModel.financialData.accounts,
                selectedIndex: viewModel.selectedAccountIndex,
                onSelect: viewModel.selectAccount,
                onDismiss: { viewModel.isAccountPickerPresented = false }
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.hidden)
            .presentationCornerRadius(28)
            .presentationBackground(Color.budgieCard)
        }
        .sheet(isPresented: $viewModel.isAddActionPresented) {
            AddTransactionSheetView(
                accounts: viewModel.financialData.accounts,
                onDismiss: { viewModel.isAddActionPresented = false },
                onAdd: { type, amount, category, account in
                    viewModel.addTransaction(type: type, amount: amount, categoryItem: category, account: account)
                }
            )
            .presentationDetents([.large])
            .presentationDragIndicator(.hidden)
            .presentationCornerRadius(28)
            .presentationBackground(Color.budgieCard)
        }
    }

    // MARK: - Top section (warm background)

    private var topSection: some View {
        ZStack(alignment: .topTrailing) {
            // Ambient glow
            Ellipse()
                .fill(Color(hex: "#D4F5EE").opacity(0.55))
                .frame(width: 280, height: 280)
                .blur(radius: 70)
                .offset(x: 60, y: 40)
                .allowsHitTesting(false)
                .accessibilityHidden(true)

            VStack(spacing: 18) {
                HeaderView(
                    user: viewModel.financialData.user,
                    notificationCount: viewModel.financialData.user.notificationCount,
                    onNotificationsTap: viewModel.openNotifications
                )

                HomeHeroCard(
                    account: viewModel.selectedAccount,
                    currency: viewModel.currency,
                    onSwitchTap: viewModel.openAccountPicker
                )

//                MetricChipsView(
//                    account: viewModel.selectedAccount,
//                    activeMetric: viewModel.activeMetric,
//                    currency: viewModel.currency,
//                    onSelect: viewModel.selectMetric
//                )
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)   // clears status bar
            .padding(.bottom, 28)
        }
    }

    // MARK: - White content section (categories + recent activity)

    private var totalCreditDue: Double {
        viewModel.financialData.accounts
            .filter { $0.icon == .credit && $0.balance < 0 }
            .reduce(0.0) { $0 + Swift.abs($1.balance) }
    }

    @ViewBuilder
    private var creditDueBanner: some View {
        if totalCreditDue > 0 {
            HStack(spacing: 14) {
                // Icon badge
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.budgieAmber.opacity(0.15))
                        .frame(width: 42, height: 42)
                    Image(systemName: "creditcard.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.budgieAmber)
                }

                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 5) {
                        Text("Credit Card Due")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                        Text("~30 days")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(Color.budgieAmber)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.budgieAmber.opacity(0.12))
                            .clipShape(Capsule())
                    }
                    Text("\(viewModel.currency) \(Int(totalCreditDue).formatted(.number)) · not included in your balance")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(Color.budgieSecondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary.opacity(0.4))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 13)
            .background(Color.budgieAmber.opacity(0.07))
            .clipShape(.rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.budgieAmber.opacity(0.3), lineWidth: 1)
            }
            .accessibilityLabel("Credit card balance \(viewModel.currency) \(Int(totalCreditDue).formatted(.number)), due in approximately 30 days, not included in total balance")
        }
    }

    private var contentSection: some View {
        VStack(spacing: 0) {
            creditDueBanner
                .padding(.top, 18)

            categoriesSection
                .padding(.top, 22)

            recentTransactionsSection
                .padding(.top, 22)

            Spacer().frame(height: 110) // clear tab bar
        }
        .padding(.horizontal, 20)
//        .frame(maxWidth: .infinity)
//        .background(Color.budgieCard)
//        .clipShape(.rect(cornerRadii: RectangleCornerRadii(
//            topLeading: 28, bottomLeading: 0, bottomTrailing: 0, topTrailing: 28
//        )))
//        .shadow(color: .black.opacity(0.06), radius: 12, y: -4)
    }

    // MARK: - Categories

    private var categoriesSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Categories")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)
                Spacer()
                Button(action: {}) {
                    Text("Manage")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color.budgieAccent)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Manage categories")
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 10)

            // Horizontal scroll of category tiles
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(viewModel.financialData.expensesByCategory, id: \.label) { cat in
                        CategorySpendTile(category: cat)
                    }
                    AddCategoryTile()
                }
                .padding(.horizontal, 4)
                .padding(.vertical, 2)
            }
            .padding(.horizontal, -4)
        }
    }

    // MARK: - Recent transactions

    private var recentTransactionsSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Recent activity")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)
                Spacer()
                Button(action: viewModel.openAllTransactions) {
                    Text("See all")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color.budgieAccent)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("See all transactions")
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 8)

            VStack(spacing: 0) {
                ForEach(
                    Array(viewModel.financialData.recentTransactions.enumerated()),
                    id: \.element.id
                ) { idx, tx in
                    PremiumRowView(
                        category: tx.category,
                        domain: tx.domain,
                        tileStyle: tx.tileStyle,
                        label: tx.label,
                        subtitle: tx.subtitle,
                        rightText: tx.amount.egpFormatted(currency: viewModel.currency, signed: !tx.category.isInvestment),
                        rightColor: tx.category.isInvestment
                            ? Color.budgieInvestColor
                            : (tx.amount.isNegative ? Color.budgieNegative : Color.budgiePositive),
                        rightSubText: nil,
                        rightSubColor: nil,
                        isLast: idx == viewModel.financialData.recentTransactions.count - 1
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
    }
}

// MARK: - Category spend tile

private struct CategorySpendTile: View {
    let category: ExpenseCategory

    private var toneColor: (bg: Color, fg: Color) {
        switch category.category {
        case .housing:   return (Color.catHousingBg,   Color.catHousingFg)
        case .groceries: return (Color.catGroceriesBg, Color.catGroceriesFg)
        case .transport: return (Color.catTransportBg, Color.catTransportFg)
        case .coffee:    return (Color.catCoffeeBg,    Color.catCoffeeFg)
        case .salary:    return (Color.catSalaryBg,    Color.catSalaryFg)
        case .dividend:  return (Color.catDividendBg,  Color.catDividendFg)
        case .stock:     return (Color.catIndexBg,     Color.catIndexFg)
        case .crypto:    return (Color.catCryptoBg,    Color.catCryptoFg)
        }
    }

    var body: some View {
        Button(action: {}) {
            VStack(spacing: 8) {
                // Icon tile
                Image(systemName: category.category.symbolName)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(toneColor.fg)
                    .frame(width: 40, height: 40)
                    .background(toneColor.bg)
                    .clipShape(.rect(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.black.opacity(0.04), lineWidth: 0.5)
                    }

                // Label
                Text(category.label)
                    .font(.system(size: 11.5, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)
                    .tracking(-0.1)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)

                // Spend amount
                Text("\u{2212}\(Int(category.amount).formatted(.number))")
                    .font(.system(size: 10.5, weight: .semibold).monospacedDigit())
                    .foregroundStyle(Color.budgieNegative)
                    .tracking(-0.1)
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 10)
            .frame(width: 92)
            .background(Color.budgieCard)
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Color.budgieBorder, lineWidth: 0.5)
            }
            .shadow(color: .black.opacity(0.03), radius: 8, y: 3)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(category.label): \(Int(category.amount).formatted(.number)) EGP")
    }
}

// MARK: - FAB button

private struct FABButton: View {
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 56, height: 56)
                .background(Color.budgiePrimary)
                .clipShape(Circle())
                .shadow(color: .black.opacity(0.22), radius: 12, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Add transaction")
        .accessibilityHint("Opens options to add expense, income, or investment")
    }
}

// MARK: - Add category tile

private struct AddCategoryTile: View {
    var body: some View {
        Button(action: {}) {
            VStack(spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.budgieBorderMedium, style: StrokeStyle(lineWidth: 1, dash: [4]))
                        .frame(width: 40, height: 40)
                    Image(systemName: "plus")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                }

                Text("Add")
                    .font(.system(size: 11.5, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .tracking(-0.1)

                Text("new")
                    .font(.system(size: 10.5))
                    .foregroundStyle(Color.budgieSecondary.opacity(0.6))
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 10)
            .frame(width: 92)
            .background(Color.clear)
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Color.budgieBorderMedium, style: StrokeStyle(lineWidth: 1, dash: [4]))
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Add new category")
    }
}
