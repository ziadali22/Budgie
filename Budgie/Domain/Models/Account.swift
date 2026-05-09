import Foundation

// MARK: - Account icon type

enum AccountIcon: String, CaseIterable, Codable {
    case all, main, debit, credit, savings, joint

    /// SF Symbol name for the account type.
    var symbolName: String {
        switch self {
        case .all:      return "rectangle.stack.fill"
        case .main:     return "house.fill"
        case .debit:    return "creditcard"
        case .credit:   return "creditcard.fill"
        case .savings:  return "banknote.fill"
        case .joint:    return "person.2.fill"
        }
    }

    var label: String {
        switch self {
        case .all:      return "All"
        case .main:     return "Main"
        case .debit:    return "Debit"
        case .credit:   return "Credit"
        case .savings:  return "Savings"
        case .joint:    return "Joint"
        }
    }
}

// MARK: - Account model

struct Account: Identifiable, Codable, Equatable {
    let id: String
    let icon: AccountIcon
    let shortName: String
    let name: String
    let number: String

    var balance: Double
    var income: Double
    var expenses: Double
    var investments: Double

    let deltaBalance: Double
    let deltaIncome: Double
    let deltaExpenses: Double
    let deltaInvestments: Double
}
