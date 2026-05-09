import Foundation

enum FinancialDataStore {
    private static let key = "budgie_financial_data_v1"

    static func save(_ data: FinancialData) {
        guard let encoded = try? JSONEncoder().encode(data) else { return }
        UserDefaults.standard.set(encoded, forKey: key)
    }

    static func load() -> FinancialData? {
        guard let raw = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(FinancialData.self, from: raw)
    }
}
