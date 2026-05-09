import SwiftUI

// MARK: - Root view

struct BillsView: View {

    @State private var viewModel: BillsViewModel

    init(viewModel: BillsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Color.budgieBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    TabScreenHeader(title: "Bills")

                    BillsSummaryCard(viewModel: viewModel)
                        .padding(.top, 4)

                    BillsRemindersTeaser(onTap: {})
                        .padding(.top, 20)

                    if viewModel.bills.isEmpty {
                        ContentUnavailableView(
                            "No Bills Added",
                            systemImage: "doc.text.fill",
                            description: Text("Tap + to add your first recurring bill or subscription.")
                        )
                        .padding(.top, 48)
                    } else {
                        if !viewModel.upcomingBills.isEmpty {
                            BillsSection(
                                title: "Upcoming",
                                count: viewModel.upcomingBills.count,
                                bills: viewModel.upcomingBills,
                                isPaidSection: false,
                                currency: viewModel.currency,
                                onToggle: viewModel.togglePaid,
                                onDelete: viewModel.deleteBill
                            )
                            .padding(.top, 28)
                        }

                        if !viewModel.paidBills.isEmpty {
                            BillsSection(
                                title: "Paid",
                                count: viewModel.paidBills.count,
                                bills: viewModel.paidBills,
                                isPaidSection: true,
                                currency: viewModel.currency,
                                onToggle: viewModel.togglePaid,
                                onDelete: viewModel.deleteBill
                            )
                            .padding(.top, 20)
                        }
                    }

                    Spacer().frame(height: 110)
                }
                .padding(.horizontal, 20)
            }
            .scrollIndicators(.hidden)

            // FAB
            Button(action: viewModel.openAddBill) {
                Image(systemName: "plus")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.budgiePrimary)
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.22), radius: 12, y: 4)
            }
            .buttonStyle(.plain)
            .padding(.trailing, 24)
            .padding(.bottom, 100)
            .accessibilityLabel("Add bill or subscription")
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $viewModel.isAddBillPresented) {
            AddBillSheet(currency: viewModel.currency, onAdd: viewModel.addBill)
                .presentationDetents([.large])
                .presentationDragIndicator(.hidden)
                .presentationCornerRadius(28)
                .presentationBackground(Color.budgieCard)
        }
    }
}

// MARK: - Summary card

private struct BillsSummaryCard: View {

    let viewModel: BillsViewModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(spacing: 0) {
            // Header row
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Bills · \(monthLabel)")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                        .textCase(.uppercase)
                        .tracking(0.6)
                    HStack(alignment: .lastTextBaseline, spacing: 4) {
                        Text(viewModel.currency)
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Color.budgieSecondary.opacity(0.7))
                            .offset(y: -4)
                        Text(viewModel.totalDue.integerFormatted)
                            .font(.system(size: 30, weight: .bold).monospacedDigit())
                            .foregroundStyle(Color.budgiePrimary)
                            .tracking(-1.2)
                    }
                }
                Spacer(minLength: 0)
                // Paid fraction ring
                ZStack {
                    Circle()
                        .stroke(Color.budgieBackground, lineWidth: 5)
                        .frame(width: 52, height: 52)
                    Circle()
                        .trim(from: 0, to: viewModel.paidProgress)
                        .stroke(Color.budgieAccent, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                        .frame(width: 52, height: 52)
                        .rotationEffect(.degrees(-90))
                        .animation(reduceMotion ? nil : .spring(duration: 0.7, bounce: 0.2), value: viewModel.paidProgress)
                    Text("\(Int(viewModel.paidProgress * 100))%")
                        .font(.system(size: 11, weight: .bold).monospacedDigit())
                        .foregroundStyle(Color.budgiePrimary)
                }
                .accessibilityLabel("\(Int(viewModel.paidProgress * 100)) percent of bills paid")
            }
            .padding(.horizontal, 18)
            .padding(.top, 18)
            .padding(.bottom, 14)

            // Progress bar
            BillProgressBar(progress: viewModel.paidProgress)
                .padding(.horizontal, 18)

            // Stats row
            HStack {
                BillStatChip(
                    icon: "circle.fill",
                    label: "\(viewModel.upcomingBills.count) remaining",
                    amount: viewModel.totalRemaining,
                    color: Color.budgieAmber,
                    currency: viewModel.currency
                )
                Spacer()
                BillStatChip(
                    icon: "checkmark.circle.fill",
                    label: "\(viewModel.paidBills.count) paid",
                    amount: viewModel.totalPaid,
                    color: Color.budgiePositive,
                    currency: viewModel.currency
                )
            }
            .padding(.horizontal, 18)
            .padding(.top, 14)
            .padding(.bottom, 18)
        }
        .background(Color.budgieCard)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
        .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
    }

    private var monthLabel: String {
        Date.now.formatted(.dateTime.month(.wide).year())
    }
}

// MARK: - Progress bar

private struct BillProgressBar: View {

    let progress: Double
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack(alignment: .leading) {
            Capsule()
                .fill(Color.budgieBackground)
                .frame(height: 7)
            Capsule()
                .fill(Color.budgieAccent)
                .frame(height: 7)
                .scaleEffect(x: max(progress, 0.01), anchor: .leading)
                .animation(reduceMotion ? nil : .spring(duration: 0.7, bounce: 0.2), value: progress)
        }
    }
}

// MARK: - Stat chip

private struct BillStatChip: View {

    let icon: String
    let label: String
    let amount: Double
    let color: Color
    let currency: String

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 9, weight: .semibold))
                    .foregroundStyle(color)
                Text(label)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
            }
            Text("\(currency) \(amount.integerFormatted)")
                .font(.system(size: 14, weight: .bold).monospacedDigit())
                .foregroundStyle(Color.budgiePrimary)
                .tracking(-0.3)
        }
    }
}

// MARK: - Bill section

private struct BillsSection: View {

    let title: String
    let count: Int
    let bills: [BillItem]
    let isPaidSection: Bool
    let currency: String
    let onToggle: (BillItem) -> Void
    let onDelete: (BillItem) -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("\(title) · \(count)")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.6)
                Spacer()
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 10)

            VStack(spacing: 0) {
                ForEach(Array(bills.enumerated()), id: \.element.id) { idx, bill in
                    BillRow(
                        bill: bill,
                        isPaidSection: isPaidSection,
                        currency: currency,
                        isLast: idx == bills.count - 1,
                        onToggle: { onToggle(bill) },
                        onDelete: { onDelete(bill) }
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

// MARK: - Bill row

private struct BillRow: View {

    let bill: BillItem
    let isPaidSection: Bool
    let currency: String
    let isLast: Bool
    let onToggle: () -> Void
    let onDelete: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                if let domain = bill.domain {
                    BrandLogoView(domain: domain, fallbackCategory: bill.category)
                } else {
                    CategoryTileView(category: bill.category)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(bill.title)
                        .font(.system(size: 14.5, weight: .semibold))
                        .foregroundStyle(isPaidSection ? Color.budgieSecondary : Color.budgiePrimary)
                    Text(bill.subtitle)
                        .font(.system(size: 12))
                        .foregroundStyle(Color.budgieSecondary)
                }

                Spacer(minLength: 0)

                VStack(alignment: .trailing, spacing: 4) {
                    Text(bill.amount.egpFormatted(currency: currency))
                        .font(.system(size: 14.5, weight: .semibold).monospacedDigit())
                        .foregroundStyle(isPaidSection ? Color.budgieSecondary : Color.budgiePrimary)
                        .tracking(-0.2)

                    if isPaidSection {
                        DuePill(label: "Paid \(bill.dueDay)", color: Color.budgiePositive, bg: Color.budgiePositiveTint)
                    } else {
                        DuePill(label: "Due \(bill.dueDay)", color: Color.budgieAmber, bg: Color.budgieAmber.opacity(0.1))
                    }
                }

                // Toggle button — 44×44 tap target
                Button(action: onToggle) {
                    Image(systemName: isPaidSection ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 22))
                        .foregroundStyle(isPaidSection ? Color.budgieAccent : Color.budgieTertiary)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isPaidSection ? "Mark \(bill.title) as unpaid" : "Mark \(bill.title) as paid")
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)

            if !isLast {
                Divider().padding(.leading, 14 + 40 + 12)
            }
        }
        .background(Color.budgieCard)
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash")
            }
        }
    }
}

// MARK: - Due pill

private struct DuePill: View {

    let label: String
    let color: Color
    let bg: Color

    var body: some View {
        Text(label)
            .font(.system(size: 10, weight: .semibold))
            .foregroundStyle(color)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(bg)
            .clipShape(Capsule())
    }
}

// MARK: - Premium teaser

private struct BillsRemindersTeaser: View {

    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.budgieAmber.opacity(0.14))
                        .frame(width: 46, height: 46)
                    Image(systemName: "bell.badge.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color.budgieAmber)
                }

                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text("Bill Reminders")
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
                    Text("Get notified before each bill is due")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.budgieSecondary)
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
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Unlock bill reminders with Budgie Premium")
    }
}
