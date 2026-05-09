import Foundation

// MARK: - Persisted models

struct AccountEntry: Codable, Identifiable {
    var id: String
    var iconRaw: String
    var shortName: String
    var name: String
    var balance: Double

    var icon: AccountIcon { AccountIcon(rawValue: iconRaw) ?? .main }
}

struct OnboardingData: Codable {
    var userName: String
    var currency: String
    var financesDescriptionID: String?
    var financialGoalID: String?
    var accounts: [AccountEntry]
}

// MARK: - Service

enum OnboardingService {
    private static let key = "budgie_onboarding_v1"

    static var isComplete: Bool {
        UserDefaults.standard.data(forKey: key) != nil
    }

    static func save(_ data: OnboardingData) {
        guard let encoded = try? JSONEncoder().encode(data) else { return }
        UserDefaults.standard.set(encoded, forKey: key)
    }

    static func load() -> OnboardingData? {
        guard let raw = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(OnboardingData.self, from: raw)
    }

    static func reset() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
