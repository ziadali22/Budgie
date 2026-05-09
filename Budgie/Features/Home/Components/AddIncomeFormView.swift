import SwiftUI

// MARK: - Income categories

enum IncomeCategory: String, CaseIterable {
    case salary     = "Salary"
    case freelance  = "Freelance"
    case business   = "Business"
    case dividend   = "Dividend"
    case gift       = "Gift"
    case other      = "Other"

    var symbolName: String {
        switch self {
        case .salary:    return "briefcase.fill"
        case .freelance: return "laptopcomputer"
        case .business:  return "building.2.fill"
        case .dividend:  return "chart.line.uptrend.xyaxis"
        case .gift:      return "gift.fill"
        case .other:     return "ellipsis.circle.fill"
        }
    }

    var iconBg: Color {
        switch self {
        case .salary:    return Color(hex: "#E4F5EB")
        case .freelance: return Color(hex: "#E8F0FA")
        case .business:  return Color(hex: "#F0EAF8")
        case .dividend:  return Color(hex: "#E6F5F0")
        case .gift:      return Color(hex: "#FFF0E8")
        case .other:     return Color(hex: "#F2F4F4")
        }
    }

    var iconFg: Color {
        switch self {
        case .salary:    return Color(hex: "#2E8F47")
        case .freelance: return Color(hex: "#2A508B")
        case .business:  return Color(hex: "#6B3FA0")
        case .dividend:  return Color(hex: "#1A7A6A")
        case .gift:      return Color(hex: "#C05A1A")
        case .other:     return Color(hex: "#6A6A6A")
        }
    }
}

// MARK: - Form view

struct AddIncomeFormView: View {
    let accounts: [Account]
    let onDone: () -> Void

    @State private var selectedAccountIdx: Int = 0
    @State private var amountText: String = ""
    @State private var selectedCategory: IncomeCategory = .salary
    @FocusState private var amountFocused: Bool

    private var displayAmount: String {
        amountText.isEmpty ? "0" : amountText
    }

    private var canSubmit: Bool {
        guard let val = Double(amountText) else { return false }
        return val > 0
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                amountSection
                accountSection
                categorySection
                addButton
                    .padding(.bottom, 8)
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 20)
        }
        .scrollIndicators(.hidden)
        .navigationTitle("Add Income")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { amountFocused = true }
    }

    // MARK: - Amount

    private var amountSection: some View {
        VStack(spacing: 6) {
            Text("Amount")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.budgieSecondary)
                .textCase(.uppercase)
                .tracking(0.6)

            ZStack {
                // Invisible text field that captures input
                TextField("", text: $amountText)
                    .keyboardType(.decimalPad)
                    .focused($amountFocused)
                    .opacity(0)
                    .frame(height: 1)

                // Styled display
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text("EGP")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                        .tracking(0.4)
                        .offset(y: -10)

                    Text(displayAmount)
                        .font(.system(size: 52, weight: .bold).monospacedDigit())
                        .foregroundStyle(amountText.isEmpty ? Color.budgieTertiary : Color.budgiePositive)
                        .tracking(-2)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        .contentTransition(.numericText())
                        .animation(.spring(duration: 0.2), value: amountText)
                }
                .onTapGesture { amountFocused = true }
            }
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
            .background(Color.budgiePositiveTint.opacity(0.5))
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(amountFocused ? Color.budgiePositive.opacity(0.4) : Color.budgieBorder, lineWidth: 1)
            }
            .onTapGesture { amountFocused = true }
        }
    }

    // MARK: - Account

    private var accountSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("To Account")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.budgieSecondary)
                .textCase(.uppercase)
                .tracking(0.6)
                .padding(.horizontal, 4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(Array(accounts.enumerated()), id: \.element.id) { idx, acc in
                        AccountChip(
                            account: acc,
                            isSelected: selectedAccountIdx == idx,
                            onTap: { selectedAccountIdx = idx }
                        )
                    }
                }
                .padding(.horizontal, 4)
                .padding(.vertical, 2)
            }
            .padding(.horizontal, -4)
        }
    }

    // MARK: - Category

    private var categorySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Category")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.budgieSecondary)
                .textCase(.uppercase)
                .tracking(0.6)
                .padding(.horizontal, 4)

            let columns = [GridItem(.adaptive(minimum: 80), spacing: 10)]
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(IncomeCategory.allCases, id: \.self) { cat in
                    IncomeCategoryTile(
                        category: cat,
                        isSelected: selectedCategory == cat,
                        onTap: { selectedCategory = cat }
                    )
                }
            }
        }
    }

    // MARK: - Add button

    private var addButton: some View {
        Button {
            onDone()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "plus")
                    .font(.system(size: 14, weight: .bold))
                Text("Add Income")
                    .font(.system(size: 16, weight: .semibold))
                    .tracking(-0.3)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(canSubmit ? Color.budgiePositive : Color.budgieSecondary.opacity(0.3))
            .clipShape(.rect(cornerRadius: 16))
            .animation(.spring(duration: 0.2), value: canSubmit)
        }
        .buttonStyle(.plain)
        .disabled(!canSubmit)
        .accessibilityLabel("Add income transaction")
    }
}

// MARK: - Account chip

private struct AccountChip: View {
    let account: Account
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button {
            withAnimation(.spring(duration: 0.22)) { onTap() }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: account.icon.symbolName)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(isSelected ? .white : Color.budgieSecondary)
                    .frame(width: 28, height: 28)
                    .background(isSelected ? Color.budgiePositive : Color.budgieWarmCream)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 1) {
                    Text(account.shortName)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(isSelected ? Color.budgiePrimary : Color.budgiePrimary)
                        .tracking(-0.2)
                    if !account.number.isEmpty {
                        Text(account.number)
                            .font(.system(size: 10.5).monospacedDigit())
                            .foregroundStyle(Color.budgieSecondary)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isSelected ? Color.budgiePositiveTint : Color.budgieCard)
            .clipShape(.rect(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .stroke(
                        isSelected ? Color.budgiePositive.opacity(0.5) : Color.budgieBorder,
                        lineWidth: isSelected ? 1 : 0.5
                    )
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(account.name)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Income category tile

private struct IncomeCategoryTile: View {
    let category: IncomeCategory
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button {
            withAnimation(.spring(duration: 0.22)) { onTap() }
        } label: {
            VStack(spacing: 8) {
                Image(systemName: category.symbolName)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(isSelected ? .white : category.iconFg)
                    .frame(width: 40, height: 40)
                    .background(isSelected ? category.iconFg : category.iconBg)
                    .clipShape(.rect(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                isSelected ? category.iconFg : category.iconFg.opacity(0.1),
                                lineWidth: isSelected ? 0 : 0.5
                            )
                    }

                Text(category.rawValue)
                    .font(.system(size: 11.5, weight: .semibold))
                    .foregroundStyle(isSelected ? Color.budgiePrimary : Color.budgieSecondary)
                    .tracking(-0.1)
            }
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .background(isSelected ? Color.budgieCard : Color.clear)
            .clipShape(.rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isSelected ? Color.budgieBorderMedium : Color.clear,
                        lineWidth: 0.5
                    )
            }
            .shadow(color: isSelected ? .black.opacity(0.04) : .clear, radius: 4, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(category.rawValue)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
