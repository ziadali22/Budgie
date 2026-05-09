import SwiftUI

// MARK: - Form mode

enum BillFormType: CaseIterable {
    case subscription, bill

    var label: String {
        switch self {
        case .subscription: return "Subscription"
        case .bill:         return "Bill"
        }
    }
}

// MARK: - Provider model

struct BillProvider: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let symbolName: String
    let iconBg: Color
    let iconFg: Color
    let category: TransactionCategory
    var domain: String? = nil

    static func == (lhs: BillProvider, rhs: BillProvider) -> Bool { lhs.id == rhs.id }
}

// MARK: - Provider catalog

extension BillProvider {

    // Streaming
    static let netflix      = BillProvider(name: "Netflix",           symbolName: "play.tv.fill",            iconBg: Color(hex: "#330A0A"), iconFg: Color(hex: "#E50914"), category: .coffee,    domain: "netflix.com")
    static let spotify      = BillProvider(name: "Spotify",           symbolName: "music.note",              iconBg: Color(hex: "#0A1E0F"), iconFg: Color(hex: "#1DB954"), category: .coffee,    domain: "spotify.com")
    static let youtube      = BillProvider(name: "YouTube Premium",   symbolName: "play.rectangle.fill",     iconBg: Color(hex: "#1E0A0A"), iconFg: Color(hex: "#FF0000"), category: .coffee,    domain: "youtube.com")
    static let appleTV      = BillProvider(name: "Apple TV+",         symbolName: "tv.fill",                 iconBg: Color(hex: "#0A0A1E"), iconFg: Color(hex: "#7B8FF7"), category: .coffee,    domain: "apple.com")
    static let disney       = BillProvider(name: "Disney+",           symbolName: "wand.and.stars",          iconBg: Color(hex: "#0A1230"), iconFg: Color(hex: "#113CCF"), category: .coffee,    domain: "disneyplus.com")
    static let amazonPrime  = BillProvider(name: "Amazon Prime",      symbolName: "shippingbox.fill",        iconBg: Color(hex: "#1A1205"), iconFg: Color(hex: "#FF9900"), category: .groceries, domain: "amazon.com")
    static let hboMax       = BillProvider(name: "Max",               symbolName: "play.tv.fill",            iconBg: Color(hex: "#0D0520"), iconFg: Color(hex: "#7B2FBE"), category: .coffee,    domain: "max.com")
    static let hulu         = BillProvider(name: "Hulu",              symbolName: "play.circle.fill",        iconBg: Color(hex: "#051A10"), iconFg: Color(hex: "#1CE783"), category: .coffee,    domain: "hulu.com")
    static let paramount    = BillProvider(name: "Paramount+",        symbolName: "mountain.2.fill",         iconBg: Color(hex: "#020E30"), iconFg: Color(hex: "#0064FF"), category: .coffee,    domain: "paramountplus.com")
    static let watchIt      = BillProvider(name: "Watch It",          symbolName: "play.circle.fill",        iconBg: Color(hex: "#1A0A05"), iconFg: Color(hex: "#FF5722"), category: .coffee,    domain: "watchit.ae")
    static let yangoPlay    = BillProvider(name: "Yango Play",        symbolName: "play.tv.fill",            iconBg: Color(hex: "#1A0508"), iconFg: Color(hex: "#FC3158"), category: .coffee,    domain: "yango.com")

    // AI Tools
    static let claudePro    = BillProvider(name: "Claude Pro",        symbolName: "brain.fill",              iconBg: Color(hex: "#2A1510"), iconFg: Color(hex: "#CC785C"), category: .coffee,    domain: "anthropic.com")
    static let chatGPT      = BillProvider(name: "ChatGPT Plus",      symbolName: "cpu",                     iconBg: Color(hex: "#081A14"), iconFg: Color(hex: "#10A37F"), category: .coffee,    domain: "openai.com")
    static let gemini       = BillProvider(name: "Gemini",            symbolName: "sparkles",                iconBg: Color(hex: "#050A1A"), iconFg: Color(hex: "#4285F4"), category: .coffee,    domain: "google.com")
    static let copilot      = BillProvider(name: "Copilot Pro",       symbolName: "keyboard.fill",           iconBg: Color(hex: "#050F20"), iconFg: Color(hex: "#0078D4"), category: .coffee,    domain: "microsoft.com")
    static let midjourney   = BillProvider(name: "Midjourney",        symbolName: "photo.artframe",          iconBg: Color(hex: "#0A0A0A"), iconFg: .white,                category: .coffee,    domain: "midjourney.com")
    static let perplexity   = BillProvider(name: "Perplexity",        symbolName: "magnifyingglass.circle.fill", iconBg: Color(hex: "#071218"), iconFg: Color(hex: "#20B2AA"), category: .coffee, domain: "perplexity.ai")

    // Productivity
    static let adobeCC      = BillProvider(name: "Adobe CC",          symbolName: "paintbrush.fill",         iconBg: Color(hex: "#330A0A"), iconFg: Color(hex: "#FF0000"), category: .coffee,    domain: "adobe.com")
    static let msOffice     = BillProvider(name: "Microsoft 365",     symbolName: "doc.text.fill",           iconBg: Color(hex: "#050F20"), iconFg: Color(hex: "#0078D4"), category: .coffee,    domain: "microsoft.com")
    static let notion       = BillProvider(name: "Notion",            symbolName: "note.text",               iconBg: Color(hex: "#0F0F0F"), iconFg: .white,                category: .coffee,    domain: "notion.so")
    static let dropbox      = BillProvider(name: "Dropbox",           symbolName: "arrow.down.circle.fill",  iconBg: Color(hex: "#050F20"), iconFg: Color(hex: "#0061FF"), category: .coffee,    domain: "dropbox.com")
    static let iCloud       = BillProvider(name: "iCloud+",           symbolName: "icloud.fill",             iconBg: Color(hex: "#050A25"), iconFg: Color(hex: "#007AFF"), category: .coffee,    domain: "apple.com")
    static let googleOne    = BillProvider(name: "Google One",        symbolName: "externaldrive.fill",      iconBg: Color(hex: "#0A1A08"), iconFg: Color(hex: "#34A853"), category: .coffee,    domain: "google.com")
    static let slack        = BillProvider(name: "Slack",             symbolName: "message.fill",            iconBg: Color(hex: "#1A0A20"), iconFg: Color(hex: "#E01E5A"), category: .coffee,    domain: "slack.com")
    static let zoom         = BillProvider(name: "Zoom",              symbolName: "video.fill",              iconBg: Color(hex: "#020A20"), iconFg: Color(hex: "#2D8CFF"), category: .coffee,    domain: "zoom.us")
    static let github       = BillProvider(name: "GitHub",            symbolName: "chevron.left.forwardslash.chevron.right", iconBg: Color(hex: "#0A0A0A"), iconFg: .white, category: .coffee,  domain: "github.com")
    static let grammarly    = BillProvider(name: "Grammarly",         symbolName: "text.badge.checkmark",    iconBg: Color(hex: "#071A10"), iconFg: Color(hex: "#15C39A"), category: .coffee,    domain: "grammarly.com")

    // Design
    static let canva        = BillProvider(name: "Canva",             symbolName: "paintpalette.fill",       iconBg: Color(hex: "#06100F"), iconFg: Color(hex: "#00C4CC"), category: .coffee,    domain: "canva.com")
    static let figma        = BillProvider(name: "Figma",             symbolName: "square.on.circle",        iconBg: Color(hex: "#1A0A0A"), iconFg: Color(hex: "#F24E1E"), category: .coffee,    domain: "figma.com")
    static let framer       = BillProvider(name: "Framer",            symbolName: "rotate.3d.fill",          iconBg: Color(hex: "#050514"), iconFg: Color(hex: "#0055FF"), category: .coffee,    domain: "framer.com")

    // Fitness & Health
    static let gym          = BillProvider(name: "Gym",               symbolName: "dumbbell.fill",           iconBg: Color(hex: "#1E0A0A"), iconFg: Color(hex: "#C0440F"), category: .transport, domain: nil)
    static let appleFit     = BillProvider(name: "Apple Fitness+",    symbolName: "figure.run",              iconBg: Color(hex: "#2A0810"), iconFg: Color(hex: "#FA2D48"), category: .transport, domain: "apple.com")
    static let calm         = BillProvider(name: "Calm",              symbolName: "moon.stars.fill",         iconBg: Color(hex: "#030D1A"), iconFg: Color(hex: "#4A90D9"), category: .transport, domain: "calm.com")
    static let headspace    = BillProvider(name: "Headspace",         symbolName: "brain.head.profile",      iconBg: Color(hex: "#1A0A0A"), iconFg: Color(hex: "#FF6B6B"), category: .transport, domain: "headspace.com")

    // Music
    static let appleMusic   = BillProvider(name: "Apple Music",       symbolName: "music.quarternote.3",     iconBg: Color(hex: "#2A0810"), iconFg: Color(hex: "#FA2D48"), category: .coffee,    domain: "apple.com")
    static let tidal        = BillProvider(name: "Tidal",             symbolName: "waveform",                iconBg: Color(hex: "#0A0A0A"), iconFg: .white,                category: .coffee,    domain: "tidal.com")

    // Gaming
    static let xboxPass     = BillProvider(name: "Xbox Game Pass",    symbolName: "gamecontroller.fill",     iconBg: Color(hex: "#051505"), iconFg: Color(hex: "#107C10"), category: .coffee,    domain: "xbox.com")
    static let psPlus       = BillProvider(name: "PlayStation Plus",  symbolName: "gamecontroller.fill",     iconBg: Color(hex: "#050A20"), iconFg: Color(hex: "#003087"), category: .coffee,    domain: "playstation.com")
    static let steam        = BillProvider(name: "Steam",             symbolName: "gamecontroller.fill",     iconBg: Color(hex: "#0A1220"), iconFg: Color(hex: "#1B2838"), category: .coffee,    domain: "steampowered.com")
    static let eaPlay       = BillProvider(name: "EA Play",           symbolName: "gamecontroller.fill",     iconBg: Color(hex: "#1A0A05"), iconFg: Color(hex: "#FF4500"), category: .coffee,    domain: "ea.com")

    static let sections: [(title: String, providers: [BillProvider])] = [
        ("Streaming",    [netflix, spotify, youtube, appleTV, disney, amazonPrime, hboMax, hulu, paramount, watchIt, yangoPlay]),
        ("AI Tools",     [claudePro, chatGPT, gemini, copilot, midjourney, perplexity]),
        ("Design",       [canva, figma, framer, adobeCC]),
        ("Productivity", [msOffice, notion, dropbox, slack, zoom, github, grammarly, iCloud, googleOne]),
        ("Fitness",      [gym, appleFit, calm, headspace]),
        ("Music",        [appleMusic, spotify, tidal]),
        ("Gaming",       [xboxPass, psPlus, steam, eaPlay]),
    ]
}

// MARK: - TransactionCategory bill helpers

private extension TransactionCategory {
    static let billCategories: [TransactionCategory] = [.housing, .transport, .groceries, .coffee]

    var billLabel: String {
        switch self {
        case .housing:   return "Housing"
        case .transport: return "Transport"
        case .groceries: return "Shopping"
        case .coffee:    return "Lifestyle"
        default:         return "Other"
        }
    }

    var billSubtitle: String {
        switch self {
        case .housing:   return "Housing"
        case .transport: return "Transport"
        case .groceries: return "Shopping"
        default:         return "Subscription"
        }
    }

    var billChipColor: Color {
        switch self {
        case .housing:   return Color.catHousingFg
        case .transport: return Color.catTransportFg
        case .groceries: return Color.catGroceriesFg
        default:         return Color.catCoffeeFg
        }
    }
}

// MARK: - Add bill sheet

struct AddBillSheet: View {

    let currency: String
    let onAdd: (BillItem) -> Void
    @Environment(\.dismiss) private var dismiss

    // Tab
    @State private var formType: BillFormType = .subscription
    @Namespace private var tabNS

    // Shared
    @State private var amountText: String = ""
    @State private var dueDay: Int = 1
    @FocusState private var isAmountFocused: Bool
    @FocusState private var isNameFocused: Bool

    // Bill-only
    @State private var billName: String = ""
    @State private var billCategory: TransactionCategory = .housing

    // Subscription-only
    @State private var selectedProvider: BillProvider? = nil
    @State private var customLabel: String = ""

    private var parsedAmount: Double {
        Double(amountText.replacingOccurrences(of: ",", with: ".")) ?? 0
    }

    private var resolvedTitle: String {
        switch formType {
        case .bill:
            return billName
        case .subscription:
            let override = customLabel.trimmingCharacters(in: .whitespaces)
            return override.isEmpty ? (selectedProvider?.name ?? "") : override
        }
    }

    private var resolvedSubtitle: String {
        switch formType {
        case .bill:
            return "Monthly · \(billCategory.billSubtitle)"
        case .subscription:
            return "Monthly · \(selectedProvider?.name ?? "Subscription")"
        }
    }

    private var resolvedCategory: TransactionCategory {
        switch formType {
        case .bill:         return billCategory
        case .subscription: return selectedProvider?.category ?? .coffee
        }
    }

    private var isValid: Bool {
        !resolvedTitle.trimmingCharacters(in: .whitespaces).isEmpty && parsedAmount > 0
    }

    var body: some View {
        VStack(spacing: 0) {
            dragHandle
            sheetHeader

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    amountSection
                        .padding(.top, 24)

                    sectionDivider
                        .padding(.top, 28)

                    if formType == .subscription {
                        subscriptionContent
                            .padding(.top, 24)
                    } else {
                        billContent
                            .padding(.top, 24)
                    }

                    dueDaySection
                        .padding(.top, 28)

                    Spacer().frame(height: 120)
                }
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
            .simultaneousGesture(
                TapGesture().onEnded {
                    isAmountFocused = false
                    isNameFocused = false
                }
            )

            addButton
        }
        .background(Color.budgieCard)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") {
                    isAmountFocused = false
                    isNameFocused = false
                }
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color.budgieAccent)
            }
        }
    }

    // MARK: - Drag handle

    private var dragHandle: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(Color.budgieBorderMedium)
            .frame(width: 36, height: 4)
            .padding(.top, 12)
            .padding(.bottom, 6)
    }

    // MARK: - Header

    private var sheetHeader: some View {
        VStack(spacing: 16) {
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                        .frame(width: 28, height: 28)
                        .background(Color.budgieBackground)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close")

                Spacer()

                Text(formType == .subscription ? "Add Subscription" : "Add Bill")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color.budgiePrimary)
                    .tracking(-0.3)

                Spacer()

                // Mirror for optical centering
                Image(systemName: "xmark")
                    .frame(width: 28, height: 28)
                    .opacity(0)
                    .accessibilityHidden(true)
            }

            // Animated tab toggle
            HStack(spacing: 0) {
                ForEach(BillFormType.allCases, id: \.label) { tab in
                    Button {
                        withAnimation(.spring(duration: 0.28)) { formType = tab }
                    } label: {
                        Text(tab.label)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(formType == tab ? Color.budgiePrimary : Color.budgieSecondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background {
                                if formType == tab {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.budgieCard)
                                        .shadow(color: .black.opacity(0.07), radius: 4, y: 2)
                                        .matchedGeometryEffect(id: "billTab", in: tabNS)
                                }
                            }
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(formType == tab ? [.isSelected] : [])
                }
            }
            .padding(4)
            .background(Color.budgieBackground)
            .clipShape(.rect(cornerRadius: 14))
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 4)
    }

    // MARK: - Amount section

    private var amountSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionHeader("Monthly amount")

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(currency)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary.opacity(0.65))
                    .offset(y: -4)

                TextField("0", text: $amountText)
                    .font(.system(size: 46, weight: .bold).monospacedDigit())
                    .foregroundStyle(parsedAmount > 0 ? Color.budgiePrimary : Color.budgieTertiary)
                    .keyboardType(.decimalPad)
                    .focused($isAmountFocused)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .accessibilityLabel("Monthly amount")
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Bill content

    private var billContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Name field
            VStack(alignment: .leading, spacing: 10) {
                sectionHeader("Bill name")
                    .padding(.horizontal, 20)

                TextField("e.g. Rent, Electricity, Internet", text: $billName)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Color.budgiePrimary)
                    .focused($isNameFocused)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 13)
                    .background(Color.budgieBackground)
                    .clipShape(.rect(cornerRadius: 14))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.budgieBorderMedium, lineWidth: 0.5)
                    }
                    .padding(.horizontal, 20)
            }

            // Category picker
            VStack(alignment: .leading, spacing: 10) {
                sectionHeader("Category")
                    .padding(.horizontal, 20)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(TransactionCategory.billCategories, id: \.self) { cat in
                            BillCategoryChip(
                                category: cat,
                                isSelected: billCategory == cat,
                                onTap: {
                                    withAnimation(.spring(duration: 0.22)) { billCategory = cat }
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 2)
                }
            }
        }
    }

    // MARK: - Subscription content

    private var subscriptionContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Provider sections
            ForEach(BillProvider.sections, id: \.title) { section in
                VStack(alignment: .leading, spacing: 10) {
                    sectionHeader(section.title)
                        .padding(.horizontal, 20)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(section.providers) { provider in
                                ProviderTile(
                                    provider: provider,
                                    isSelected: selectedProvider == provider,
                                    onTap: {
                                        withAnimation(.spring(duration: 0.22)) {
                                            selectedProvider = (selectedProvider == provider) ? nil : provider
                                            if selectedProvider != nil { customLabel = "" }
                                        }
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 4)
                    }
                }
            }

            // Custom label field (optional override or custom subscription name)
            VStack(alignment: .leading, spacing: 10) {
                sectionHeader(selectedProvider == nil ? "Subscription name" : "Custom label (optional)")
                    .padding(.horizontal, 20)

                TextField(selectedProvider?.name ?? "e.g. Family Netflix, Canva Pro", text: $customLabel)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Color.budgiePrimary)
                    .focused($isNameFocused)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 13)
                    .background(Color.budgieBackground)
                    .clipShape(.rect(cornerRadius: 14))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.budgieBorderMedium, lineWidth: 0.5)
                    }
                    .padding(.horizontal, 20)
            }
        }
    }

    // MARK: - Due day section

    private var dueDaySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionHeader("Due day of month")
                .padding(.horizontal, 20)

            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 7) {
                        ForEach(1 ... 31, id: \.self) { day in
                            Button {
                                withAnimation(.spring(duration: 0.22)) { dueDay = day }
                            } label: {
                                Text("\(day)")
                                    .font(.system(size: 13, weight: dueDay == day ? .bold : .medium).monospacedDigit())
                                    .foregroundStyle(dueDay == day ? .white : Color.budgiePrimary)
                                    .frame(width: 38, height: 38)
                                    .background(dueDay == day ? Color.budgieAccent : Color.budgieBackground)
                                    .clipShape(Circle())
                                    .overlay {
                                        if dueDay != day {
                                            Circle().stroke(Color.budgieBorderMedium, lineWidth: 0.5)
                                        }
                                    }
                            }
                            .buttonStyle(.plain)
                            .id(day)
                            .accessibilityLabel("Day \(day)")
                            .accessibilityAddTraits(dueDay == day ? .isSelected : [])
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 4)
                }
                .onAppear {
                    proxy.scrollTo(dueDay, anchor: .center)
                }
                .onChange(of: dueDay) { _, newDay in
                    withAnimation { proxy.scrollTo(newDay, anchor: .center) }
                }
            }
        }
    }

    // MARK: - Add button

    private var addButton: some View {
        Button {
            let resolvedDomain: String? = formType == .subscription ? selectedProvider?.domain : nil
            let bill = BillItem(
                id: UUID(),
                title: resolvedTitle.trimmingCharacters(in: .whitespaces),
                subtitle: resolvedSubtitle,
                amount: parsedAmount,
                dueDay: dueDay,
                category: resolvedCategory,
                isPaid: false,
                domain: resolvedDomain
            )
            onAdd(bill)
        } label: {
            Text("Add \(formType == .subscription ? "Subscription" : "Bill")")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(isValid ? Color.budgiePrimary : Color.budgieSecondary.opacity(0.25))
                .clipShape(.rect(cornerRadius: 18))
        }
        .buttonStyle(.plain)
        .disabled(!isValid)
        .animation(.spring(duration: 0.2), value: isValid)
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 32)
        .background(Color.budgieCard)
        .accessibilityLabel("Add \(formType == .subscription ? "subscription" : "bill")")
        .accessibilityHint(isValid ? "" : "Enter \(formType == .subscription ? "a name or provider" : "a name") and amount to continue")
    }

    // MARK: - Helpers

    private var sectionDivider: some View {
        Divider().padding(.horizontal, 20)
    }

    private func sectionHeader(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(Color.budgieSecondary)
            .textCase(.uppercase)
            .tracking(0.6)
    }
}

// MARK: - Provider tile

private struct ProviderTile: View {

    let provider: BillProvider
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.budgieCard)
                        .frame(width: 54, height: 54)
                        .shadow(color: .black.opacity(0.07), radius: 8, y: 2)

                    if let domain = provider.domain {
                        ProviderLogoImage(domain: domain, fallbackSymbol: provider.symbolName, fallbackFg: provider.iconFg)
                            .frame(width: 34, height: 34)
                    } else {
                        Image(systemName: provider.symbolName)
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(provider.iconFg)
                    }
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(isSelected ? Color.budgieAccent : Color.budgieBorder, lineWidth: isSelected ? 2 : 0.5)
                }
                .overlay(alignment: .topTrailing) {
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color.budgieAccent)
                            .background(Circle().fill(Color.budgieCard).padding(2))
                            .offset(x: 7, y: -7)
                    }
                }

                Text(provider.name)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(isSelected ? Color.budgieAccent : Color.budgiePrimary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(width: 64, height: 28, alignment: .top)
            }
        }
        .buttonStyle(.plain)
        .animation(.spring(duration: 0.22), value: isSelected)
        .accessibilityLabel("\(provider.name)\(isSelected ? ", selected" : "")")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Provider logo (logo.dev with SF Symbol fallback)

private struct ProviderLogoImage: View {
    let domain: String
    let fallbackSymbol: String
    let fallbackFg: Color

    private var logoURL: URL? {
        URL(string: "https://img.logo.dev/\(domain)?token=\(BudgieConfig.logoDevToken)&size=200&format=png")
    }

    var body: some View {
        AsyncImage(url: logoURL) { phase in
            switch phase {
            case .success(let image):
                image.resizable().scaledToFit()
                    .transition(.opacity.animation(.easeIn(duration: 0.2)))
            default:
                Image(systemName: fallbackSymbol)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(fallbackFg)
            }
        }
    }
}

// MARK: - Bill category chip

private struct BillCategoryChip: View {

    let category: TransactionCategory
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 7) {
                Image(systemName: category.symbolName)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(isSelected ? .white : category.billChipColor)

                Text(category.billLabel)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(isSelected ? .white : Color.budgiePrimary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 9)
            .background(isSelected ? Color.budgieAccent : Color.budgieBackground)
            .clipShape(Capsule())
            .overlay {
                Capsule().stroke(
                    isSelected ? Color.budgieAccent : Color.budgieBorderMedium,
                    lineWidth: 0.5
                )
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(category.billLabel)\(isSelected ? ", selected" : "")")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
