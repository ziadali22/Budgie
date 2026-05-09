import Foundation

// MARK: - Plan

enum PremiumPlan: Equatable {
    case free
    case monthly
    case annual
}

// MARK: - Status

struct PremiumStatus: Equatable {
    let plan: PremiumPlan
    let renewsAt: Date?

    var isPremium: Bool { plan != .free }

    var planLabel: String {
        switch plan {
        case .free:    return "Free"
        case .monthly: return "Monthly"
        case .annual:  return "Annual"
        }
    }
}

// MARK: - Billing cycle

enum BillingCycle: String, CaseIterable {
    case monthly = "Monthly"
    case annual  = "Annual"
}
