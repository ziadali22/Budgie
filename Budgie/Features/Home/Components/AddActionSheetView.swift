import SwiftUI

// MARK: - Transaction type

enum AddActionType: String, CaseIterable {
    case income     = "Income"
    case expense    = "Expense"
    case investment = "Investment"

    var symbolName: String {
        switch self {
        case .income:     return "arrow.down.left"
        case .expense:    return "arrow.up.right"
        case .investment: return "chart.line.uptrend.xyaxis"
        }
    }

    var themeColor: Color {
        switch self {
        case .income:     return Color.budgiePositive
        case .expense:    return Color.budgieNegative
        case .investment: return Color(hex: "#2A508B")
        }
    }

    var themeTint: Color {
        switch self {
        case .income:     return Color.budgiePositiveTint
        case .expense:    return Color.budgieNegativeTint
        case .investment: return Color.budgieInvestTint
        }
    }

    var buttonLabel: String {
        switch self {
        case .income:     return "Add Income"
        case .expense:    return "Add Expense"
        case .investment: return "Add Investment"
        }
    }

    var accountLabel: String {
        switch self {
        case .income:     return "To Account"
        case .expense:    return "From Account"
        case .investment: return "From Account"
        }
    }
}

// MARK: - Category item

struct TransactionCategoryItem: Identifiable, Hashable {
    let id: String
    let name: String
    let symbol: String
    let bg: Color
    let fg: Color

    static let incomeItems: [TransactionCategoryItem] = [
        .init(id: "salary",    name: "Salary",    symbol: "banknote.fill",               bg: Color(hex: "#FFF8E1"), fg: Color(hex: "#B8860B")),
        .init(id: "freelance", name: "Freelance", symbol: "laptopcomputer",              bg: Color(hex: "#E8F0FA"), fg: Color(hex: "#2A508B")),
        .init(id: "work",      name: "Work",      symbol: "briefcase.fill",              bg: Color(hex: "#E8F0FA"), fg: Color(hex: "#1A4A8A")),
        .init(id: "bonus",     name: "Bonus",     symbol: "gift.fill",                   bg: Color(hex: "#FFF0E8"), fg: Color(hex: "#C05A1A")),
        .init(id: "cashback",  name: "Cashback",  symbol: "tag.fill",                    bg: Color(hex: "#E6F5F0"), fg: Color(hex: "#1A7A6A")),
        .init(id: "dividend",  name: "Dividend",  symbol: "chart.line.uptrend.xyaxis",   bg: Color(hex: "#E4F5EB"), fg: Color(hex: "#2E8F47")),
        .init(id: "business",  name: "Business",  symbol: "building.2.fill",             bg: Color(hex: "#F0EAF8"), fg: Color(hex: "#6B3FA0")),
    ]

    static let expenseItems: [TransactionCategoryItem] = [
        .init(id: "food",      name: "Food",          symbol: "fork.knife",                          bg: Color(hex: "#FCE4EC"), fg: Color(hex: "#AD1457")),
        .init(id: "housing",   name: "Housing",       symbol: "house.fill",                          bg: Color(hex: "#FFF3E0"), fg: Color(hex: "#B85A00")),
        .init(id: "transport", name: "Transport",     symbol: "car.fill",                            bg: Color(hex: "#E3F2FD"), fg: Color(hex: "#1565C0")),
        .init(id: "shopping",  name: "Shopping",      symbol: "cart.fill",                           bg: Color(hex: "#FFF8E1"), fg: Color(hex: "#F57F17")),
        .init(id: "health",    name: "Health",        symbol: "heart.fill",                          bg: Color(hex: "#FAEDE8"), fg: Color(hex: "#B84219")),
        .init(id: "entertain", name: "Entertainment", symbol: "film.fill",                           bg: Color(hex: "#EDE7F6"), fg: Color(hex: "#512DA8")),
        .init(id: "utilities", name: "Utilities",     symbol: "bolt.fill",                           bg: Color(hex: "#FFFDE7"), fg: Color(hex: "#E65100")),
        .init(id: "travel",    name: "Travel",        symbol: "airplane",                            bg: Color(hex: "#E0F7FA"), fg: Color(hex: "#00838F")),
        .init(id: "fuel",      name: "Fuel",          symbol: "fuelpump.fill",                       bg: Color(hex: "#ECEFF1"), fg: Color(hex: "#455A64")),
        .init(id: "education", name: "Education",     symbol: "graduationcap.fill",                  bg: Color(hex: "#E0F2F1"), fg: Color(hex: "#00695C")),
        .init(id: "personal",  name: "Personal Care", symbol: "scissors",                            bg: Color(hex: "#FCE4EC"), fg: Color(hex: "#C2185B")),
        .init(id: "subs",      name: "Subscriptions", symbol: "repeat",                              bg: Color(hex: "#EDE7F6"), fg: Color(hex: "#6A1B9A")),
        .init(id: "atm",       name: "ATM",           symbol: "banknote.fill",                       bg: Color(hex: "#ECEFF1"), fg: Color(hex: "#546E7A")),
        .init(id: "transfer",  name: "Transfer",      symbol: "arrow.left.arrow.right",              bg: Color(hex: "#EDE7F6"), fg: Color(hex: "#4527A0")),
        .init(id: "refund",    name: "Refund",        symbol: "arrow.counterclockwise.circle.fill",  bg: Color(hex: "#EDE7F6"), fg: Color(hex: "#7B1FA2")),
    ]

    static let investmentItems: [TransactionCategoryItem] = [
        .init(id: "stocks",    name: "Stocks",      symbol: "chart.bar.fill",             bg: Color(hex: "#E8F0FA"), fg: Color(hex: "#2A508B")),
        .init(id: "funds",     name: "Funds",       symbol: "dollarsign.circle.fill",     bg: Color(hex: "#E6F5F0"), fg: Color(hex: "#1A7A6A")),
        .init(id: "crypto",    name: "Crypto",      symbol: "bitcoinsign.circle.fill",    bg: Color(hex: "#FFF3E0"), fg: Color(hex: "#B85A00")),
        .init(id: "realestate",name: "Real Estate", symbol: "building.columns.fill",      bg: Color(hex: "#F0EAF8"), fg: Color(hex: "#6B3FA0")),
        .init(id: "bonds",     name: "Bonds",       symbol: "lock.shield.fill",           bg: Color(hex: "#E4F5EB"), fg: Color(hex: "#2E8F47")),
    ]
}

// MARK: - Unified add transaction sheet

struct AddTransactionSheetView: View {
    let accounts: [Account]
    let onDismiss: () -> Void
    let onAdd: (AddActionType, Double, TransactionCategoryItem, Account) -> Void

    private var specificAccounts: [Account] {
        accounts.filter { $0.icon != .all }
    }

    @State private var selectedType: AddActionType = .income
    @State private var amountText: String = ""
    @State private var selectedAccountIdx: Int = 0
    @State private var selectedCategory: TransactionCategoryItem? = TransactionCategoryItem.incomeItems.first
    @State private var customCategories: [TransactionCategoryItem] = []
    @State private var isCreatingCategory = false
    @FocusState private var amountFocused: Bool
    @Namespace private var tabNamespace

    private var categories: [TransactionCategoryItem] {
        let base: [TransactionCategoryItem]
        switch selectedType {
        case .income:     base = TransactionCategoryItem.incomeItems
        case .expense:    base = TransactionCategoryItem.expenseItems
        case .investment: base = TransactionCategoryItem.investmentItems
        }
        return base + customCategories
    }

    private var canSubmit: Bool {
        guard let val = Double(amountText) else { return false }
        return val > 0
    }

    var body: some View {
        VStack(spacing: 0) {
            topHeader

            ScrollView {
                VStack(spacing: 24) {
                    amountSection
                    accountSection
                    categorySection
                    addButton
                        .padding(.bottom, 8)
                }
                .padding(.top, 16)
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .frame(maxWidth: .infinity)
        .simultaneousGesture(
            TapGesture().onEnded { amountFocused = false }
        )
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { amountFocused = false }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(selectedType.themeColor)
            }
        }
        .onChange(of: selectedType) {
            amountFocused = false
            selectedCategory = categories.first
        }
        .sheet(isPresented: $isCreatingCategory) {
            CreateCategoryView { newItem in
                customCategories.append(newItem)
                withAnimation(.spring(duration: 0.22)) { selectedCategory = newItem }
            }
            .presentationDetents([.large])
            .presentationDragIndicator(.hidden)
            .presentationCornerRadius(28)
            .presentationBackground(Color.budgieCard)
        }
        .animation(.spring(duration: 0.25), value: selectedType)
    }

    // MARK: - Top header (drag handle + title + type tabs)

    private var topHeader: some View {
        VStack(spacing: 0) {
            // Drag handle
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.budgieBorderMedium)
                .frame(width: 36, height: 4)
                .padding(.top, 12)

            // Title row
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("New Transaction")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(Color.budgiePrimary)
                        .tracking(-0.5)
                    Text(selectedType.rawValue + " · " + selectedType.accountLabel)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(selectedType.themeColor)
                        .animation(.none, value: selectedType)
                }
                Spacer()
                // Colored type icon badge
                Image(systemName: selectedType.symbolName)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(selectedType.themeColor)
                    .frame(width: 40, height: 40)
                    .background(selectedType.themeTint)
                    .clipShape(Circle())
                    .overlay {
                        Circle().stroke(selectedType.themeColor.opacity(0.2), lineWidth: 1)
                    }
                    .transition(.scale.combined(with: .opacity))
                    .id(selectedType)

                Button {
                    onDismiss()
                } label: {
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

            // Type selector tabs
            HStack(spacing: 0) {
                ForEach(AddActionType.allCases, id: \.self) { type in
                    Button {
                        withAnimation(.spring(duration: 0.25)) { selectedType = type }
                    } label: {
                        VStack(spacing: 4) {
                            HStack(spacing: 5) {
                                Image(systemName: type.symbolName)
                                    .font(.system(size: 11, weight: .bold))
                                Text(type.rawValue)
                                    .font(.system(size: 13, weight: .semibold))
                                    .tracking(-0.2)
                            }
                            .foregroundStyle(selectedType == type ? type.themeColor : Color.budgieSecondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                        }
                        .overlay(alignment: .bottom) {
                            if selectedType == type {
                                Capsule()
                                    .fill(type.themeColor)
                                    .frame(height: 2.5)
                                    .padding(.horizontal, 16)
                                    .matchedGeometryEffect(id: "typeTab", in: tabNamespace)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(type.rawValue)
                    .accessibilityAddTraits(selectedType == type ? .isSelected : [])
                }
            }
            .background(alignment: .bottom) {
                Divider()
            }
        }
        .background(Color.budgieCard)
    }

    // MARK: - Amount

    private var amountSection: some View {
        ZStack {
            TextField("", text: $amountText)
                .keyboardType(.decimalPad)
                .focused($amountFocused)
                .opacity(0)
                .frame(height: 1)

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("EGP")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .tracking(0.4)
                    .offset(y: -10)

                Text(amountText.isEmpty ? "0" : amountText)
                    .font(.system(size: 52, weight: .bold).monospacedDigit())
                    .foregroundStyle(amountText.isEmpty ? Color.budgieTertiary : selectedType.themeColor)
                    .tracking(-2)
                    .lineLimit(1)
                    .minimumScaleFactor(0.4)
                    .contentTransition(.numericText())
                    .animation(.spring(duration: 0.2), value: amountText)
            }
        }
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity)
        .background(selectedType.themeTint.opacity(0.5))
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(
                    amountFocused ? selectedType.themeColor.opacity(0.5) : Color.budgieBorder,
                    lineWidth: 1
                )
                .animation(.easeInOut(duration: 0.2), value: amountFocused)
        }
        .onTapGesture { amountFocused = true }
        .accessibilityLabel("Amount in EGP")
        .accessibilityValue(amountText.isEmpty ? "0" : amountText)
    }

    // MARK: - Account

    private var accountSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(selectedType.accountLabel)
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.budgieSecondary)
                .textCase(.uppercase)
                .tracking(0.6)
                .padding(.horizontal, 4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(Array(specificAccounts.enumerated()), id: \.element.id) { idx, acc in
                        AccountPickChip(
                            account: acc,
                            isSelected: selectedAccountIdx == idx,
                            themeColor: selectedType.themeColor,
                            themeTint: selectedType.themeTint,
                            onTap: {
                                withAnimation(.spring(duration: 0.25)) { selectedAccountIdx = idx }
                            }
                        )
                    }
                }
                .padding(.horizontal, 4)
                .padding(.vertical, 8)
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

            let columns = [GridItem(.adaptive(minimum: 76), spacing: 10)]
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(categories) { cat in
                    TransactionCategoryTile(
                        item: cat,
                        isSelected: selectedCategory?.id == cat.id,
                        onTap: {
                            withAnimation(.spring(duration: 0.22)) { selectedCategory = cat }
                        }
                    )
                }
                // Custom tile — same size as other tiles, opens creator
                CustomCategoryTile(themeColor: selectedType.themeColor, onTap: { isCreatingCategory = true })
            }
        }
    }

    // MARK: - Add button

    private var addButton: some View {
        Button {
            guard let amount = Double(amountText), amount > 0,
                  let category = selectedCategory,
                  selectedAccountIdx < specificAccounts.count else { return }
            onAdd(selectedType, amount, category, specificAccounts[selectedAccountIdx])
        } label: {
            HStack(spacing: 8) {
                Image(systemName: selectedType.symbolName)
                    .font(.system(size: 14, weight: .bold))
                Text(selectedType.buttonLabel)
                    .font(.system(size: 16, weight: .semibold))
                    .tracking(-0.3)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(canSubmit ? selectedType.themeColor : Color.budgieSecondary.opacity(0.25))
            .clipShape(.rect(cornerRadius: 16))
            .animation(.spring(duration: 0.2), value: canSubmit)
        }
        .buttonStyle(.plain)
        .disabled(!canSubmit)
        .accessibilityLabel(selectedType.buttonLabel)
    }
}

// MARK: - Account pick chip

private struct AccountPickChip: View {
    let account: Account
    let isSelected: Bool
    let themeColor: Color
    let themeTint: Color
    let onTap: () -> Void

    var body: some View {
        Button { onTap() } label: {
            ZStack(alignment: .topTrailing) {
                // Card body
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(cardColor)

                // Subtle highlight
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(LinearGradient(
                        colors: [.white.opacity(0.12), .clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))

                // Content
                VStack(alignment: .leading, spacing: 0) {
                    // Top row
                    HStack(alignment: .center) {
                        Image(systemName: account.icon.symbolName)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.9))
                        Spacer()
                        Text(maskedNumber)
                            .font(.system(size: 11, weight: .medium).monospacedDigit())
                            .foregroundStyle(.white.opacity(0.6))
                            .tracking(0.5)
                    }

                    Spacer()

                    // Balance
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Balance")
                            .font(.system(size: 9, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.55))
                            .tracking(0.8)
                        Text(balanceText)
                            .font(.system(size: 18, weight: .bold).monospacedDigit())
                            .foregroundStyle(.white)
                            .minimumScaleFactor(0.6)
                            .lineLimit(1)
                    }

                    Spacer()

                    // Account name
                    Text(account.shortName)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(1)
                }
                .padding(12)
                .frame(width: 155, height: 96)

                // Checkmark badge
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 17))
                        .foregroundStyle(.white)
                        .background(Circle().fill(.white.opacity(0.25)).padding(-3))
                        .padding(8)
                }
            }
            .frame(width: 155, height: 96)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .scaleEffect(isSelected ? 1.03 : 1.0)
            .animation(.spring(duration: 0.22), value: isSelected)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(account.name)
        .accessibilityValue(account.balance.egpFormatted())
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var cardColor: Color {
        switch account.icon {
        case .all:     return Color(hex: "#2D9E7A")
        case .main:    return Color(hex: "#1A1A2E")
        case .debit:   return Color(hex: "#2C6FBF")
        case .credit:  return Color(hex: "#C27C1A")
        case .savings: return Color(hex: "#1E6B45")
        case .joint:   return Color(hex: "#5B4FCF")
        }
    }

    private var maskedNumber: String {
        let digits = account.number.filter { $0.isNumber }
        guard !digits.isEmpty else { return "" }
        return "**** **** \(digits.suffix(4))"
    }

    private var balanceText: String {
        let absVal = Int(Swift.abs(account.balance))
        return absVal.formatted(.number)
    }
}

// MARK: - Custom category tile

private struct CustomCategoryTile: View {
    let themeColor: Color
    let onTap: () -> Void

    var body: some View {
        Button { onTap() } label: {
            VStack(spacing: 7) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(themeColor.opacity(0.35), style: StrokeStyle(lineWidth: 1.5, dash: [4]))
                        .frame(width: 40, height: 40)
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(themeColor)
                }
                Text("Custom")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(themeColor)
                    .tracking(-0.1)
            }
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(themeColor.opacity(0.06))
            .clipShape(.rect(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .stroke(themeColor.opacity(0.2), style: StrokeStyle(lineWidth: 1, dash: [4]))
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Create custom category")
    }
}

// MARK: - Category tile

private struct TransactionCategoryTile: View {
    let item: TransactionCategoryItem
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            VStack(spacing: 7) {
                Image(systemName: item.symbol)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(isSelected ? .white : item.fg)
                    .frame(width: 40, height: 40)
                    .background(isSelected ? item.fg : item.bg)
                    .clipShape(.rect(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(item.fg.opacity(isSelected ? 0 : 0.08), lineWidth: 0.5)
                    }

                Text(item.name)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(isSelected ? Color.budgiePrimary : Color.budgieSecondary)
                    .tracking(-0.1)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(isSelected ? Color.budgieCard : Color.clear)
            .clipShape(.rect(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isSelected ? Color.budgieBorderMedium : Color.clear, lineWidth: 0.5)
            }
            .shadow(color: isSelected ? .black.opacity(0.04) : .clear, radius: 4, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(item.name)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Create custom category

struct CreateCategoryView: View {
    let onSave: (TransactionCategoryItem) -> Void

    @State private var name: String = ""
    @State private var selectedColorIdx: Int = 0
    @State private var selectedSymbol: String = "tag.fill"
    @FocusState private var nameFocused: Bool
    @Environment(\.dismiss) private var dismiss

    private let colorPresets: [(bg: Color, fg: Color)] = [
        (Color(hex: "#E4F5EB"), Color(hex: "#2E8F47")),
        (Color(hex: "#E3F2FD"), Color(hex: "#1565C0")),
        (Color(hex: "#EDE7F6"), Color(hex: "#512DA8")),
        (Color(hex: "#FCE4EC"), Color(hex: "#AD1457")),
        (Color(hex: "#FFF3E0"), Color(hex: "#B85A00")),
        (Color(hex: "#E0F7FA"), Color(hex: "#00838F")),
        (Color(hex: "#FFFDE7"), Color(hex: "#E65100")),
        (Color(hex: "#ECEFF1"), Color(hex: "#455A64")),
    ]

    private let symbolOptions: [String] = [
        "tag.fill", "star.fill", "flag.fill", "bookmark.fill",
        "bell.fill", "moon.fill", "flame.fill", "leaf.fill",
        "drop.fill", "snowflake", "pawprint.fill", "figure.run",
        "dumbbell.fill", "bicycle", "tshirt.fill", "bag.fill",
        "paintbrush.fill", "music.note", "headphones", "gamecontroller.fill",
        "camera.fill", "phone.fill", "envelope.fill", "map.fill",
        "wrench.fill", "hammer.fill", "stethoscope", "cross.fill",
        "book.fill", "graduationcap.fill", "trophy.fill", "rosette",
    ]

    private var selectedColors: (bg: Color, fg: Color) { colorPresets[selectedColorIdx] }
    private var canSave: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        VStack(spacing: 0) {
            // Handle + header
            VStack(spacing: 0) {
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.budgieBorderMedium)
                    .frame(width: 36, height: 4)
                    .padding(.top, 12)

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("New Category")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(Color.budgiePrimary)
                            .tracking(-0.5)
                        Text("Custom · just for you")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(Color.budgieSecondary)
                    }
                    Spacer()
                    // Live preview icon
                    Image(systemName: selectedSymbol)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(selectedColors.fg)
                        .frame(width: 48, height: 48)
                        .background(selectedColors.bg)
                        .clipShape(.rect(cornerRadius: 14))
                        .overlay {
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(selectedColors.fg.opacity(0.15), lineWidth: 0.5)
                        }
                        .animation(.spring(duration: 0.2), value: selectedSymbol)
                        .animation(.spring(duration: 0.2), value: selectedColorIdx)

                    Button {
                        dismiss()
                    } label: {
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

            ScrollView {
                VStack(spacing: 24) {
                    // Name field
                    VStack(alignment: .leading, spacing: 10) {
                        sectionLabel("Category Name")
                        TextField("e.g. Coffee, Gym, Rent…", text: $name)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(Color.budgiePrimary)
                            .focused($nameFocused)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 13)
                            .background(Color.budgieBackground)
                            .clipShape(.rect(cornerRadius: 12))
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(
                                        nameFocused ? selectedColors.fg.opacity(0.5) : Color.budgieBorder,
                                        lineWidth: 1
                                    )
                            }
                    }

                    // Color picker
                    VStack(alignment: .leading, spacing: 10) {
                        sectionLabel("Color")
                        HStack(spacing: 10) {
                            ForEach(0..<colorPresets.count, id: \.self) { idx in
                                let preset = colorPresets[idx]
                                Button {
                                    withAnimation(.spring(duration: 0.2)) { selectedColorIdx = idx }
                                } label: {
                                    ZStack {
                                        Circle()
                                            .fill(preset.fg)
                                            .frame(width: 32, height: 32)
                                        if selectedColorIdx == idx {
                                            Circle()
                                                .stroke(.white, lineWidth: 2.5)
                                                .frame(width: 22, height: 22)
                                        }
                                    }
                                    .overlay {
                                        Circle()
                                            .stroke(selectedColorIdx == idx ? preset.fg : Color.clear, lineWidth: 2)
                                            .frame(width: 36, height: 36)
                                    }
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel("Color option \(idx + 1)")
                                .accessibilityAddTraits(selectedColorIdx == idx ? .isSelected : [])
                            }
                            Spacer()
                        }
                    }

                    // Icon picker
                    VStack(alignment: .leading, spacing: 10) {
                        sectionLabel("Icon")
                        let cols = [GridItem(.adaptive(minimum: 52), spacing: 10)]
                        LazyVGrid(columns: cols, spacing: 10) {
                            ForEach(symbolOptions, id: \.self) { sym in
                                Button {
                                    withAnimation(.spring(duration: 0.2)) { selectedSymbol = sym }
                                } label: {
                                    Image(systemName: sym)
                                        .font(.system(size: 18, weight: .medium))
                                        .foregroundStyle(selectedSymbol == sym ? selectedColors.fg : Color.budgieSecondary)
                                        .frame(width: 52, height: 52)
                                        .background(selectedSymbol == sym ? selectedColors.bg : Color.budgieBackground)
                                        .clipShape(.rect(cornerRadius: 12))
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(
                                                    selectedSymbol == sym ? selectedColors.fg.opacity(0.4) : Color.budgieBorder,
                                                    lineWidth: selectedSymbol == sym ? 1.5 : 0.5
                                                )
                                        }
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel(sym)
                                .accessibilityAddTraits(selectedSymbol == sym ? .isSelected : [])
                            }
                        }
                    }

                    // Save button
                    Button {
                        let trimmed = name.trimmingCharacters(in: .whitespaces)
                        guard !trimmed.isEmpty else { return }
                        let newItem = TransactionCategoryItem(
                            id: "custom_\(UUID().uuidString)",
                            name: trimmed,
                            symbol: selectedSymbol,
                            bg: selectedColors.bg,
                            fg: selectedColors.fg
                        )
                        onSave(newItem)
                        dismiss()
                    } label: {
                        Text("Save Category")
                            .font(.system(size: 16, weight: .semibold))
                            .tracking(-0.3)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(canSave ? selectedColors.fg : Color.budgieSecondary.opacity(0.25))
                            .clipShape(.rect(cornerRadius: 16))
                            .animation(.spring(duration: 0.2), value: canSave)
                    }
                    .buttonStyle(.plain)
                    .disabled(!canSave)
                    .padding(.bottom, 8)
                    .accessibilityLabel("Save custom category")
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 16)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { nameFocused = false }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(selectedColors.fg)
            }
        }
        .onAppear { nameFocused = true }
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(Color.budgieSecondary)
            .textCase(.uppercase)
            .tracking(0.6)
            .padding(.horizontal, 4)
    }
}
