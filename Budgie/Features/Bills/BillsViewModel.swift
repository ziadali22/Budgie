import SwiftUI

@Observable
@MainActor
final class BillsViewModel {

    // MARK: State
    var bills: [BillItem]
    let currency: String
    var isAddBillPresented: Bool = false

    private static let billsKey = "budgie_bills_v1"

    // MARK: Init
    init(financeService: FinanceServiceProtocol) {
        bills = Self.loadBills()
        currency = financeService.fetchFinancialData().user.currency
    }

    // MARK: Persistence

    private static func loadBills() -> [BillItem] {
        guard let raw = UserDefaults.standard.data(forKey: billsKey),
              let decoded = try? JSONDecoder().decode([BillItem].self, from: raw)
        else { return [] }
        return decoded
    }

    private func saveBills() {
        guard let encoded = try? JSONEncoder().encode(bills) else { return }
        UserDefaults.standard.set(encoded, forKey: Self.billsKey)
    }

    // MARK: Derived state

    var upcomingBills: [BillItem] { bills.filter { !$0.isPaid }.sorted { $0.dueDay < $1.dueDay } }
    var paidBills: [BillItem]    { bills.filter {  $0.isPaid }.sorted { $0.dueDay < $1.dueDay } }
    var totalDue: Double         { bills.reduce(0) { $0 + $1.amount } }
    var totalPaid: Double        { paidBills.reduce(0) { $0 + $1.amount } }
    var totalRemaining: Double   { upcomingBills.reduce(0) { $0 + $1.amount } }

    var paidProgress: Double {
        bills.isEmpty ? 0 : Double(paidBills.count) / Double(bills.count)
    }

    // MARK: Intents

    func togglePaid(for item: BillItem) {
        guard let idx = bills.firstIndex(of: item) else { return }
        withAnimation(.spring(duration: 0.32)) {
            bills[idx].isPaid.toggle()
        }
        saveBills()
    }

    func openAddBill() {
        isAddBillPresented = true
    }

    func addBill(_ bill: BillItem) {
        withAnimation(.spring(duration: 0.32)) {
            bills.append(bill)
        }
        isAddBillPresented = false
        saveBills()
    }

    func deleteBill(_ bill: BillItem) {
        withAnimation(.spring(duration: 0.32)) {
            bills.removeAll { $0.id == bill.id }
        }
        saveBills()
    }

}
