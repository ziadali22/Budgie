import SwiftUI

// MARK: - Option model

struct QuestionOption: Identifiable, Hashable {
    let id: String
    let title: String
    let symbolName: String
    let accentColor: Color
    let tintColor: Color
}

// MARK: - Question model

struct OnboardingQuestion {
    let eyebrow: String
    let title: String
    let subtitle: String
    let options: [QuestionOption]
}

// MARK: - Static instances

extension OnboardingQuestion {

    static let financesDescription = OnboardingQuestion(
        eyebrow: "Your Situation",
        title: "How would you\ndescribe your\nfinances today?",
        subtitle: "This helps us set up the right experience for you.",
        options: [
            QuestionOption(
                id: "fresh",
                title: "I'm starting fresh, no tracking yet",
                symbolName: "sparkles",
                accentColor: Color(hex: "#6B3FA0"),
                tintColor: Color(hex: "#F0EAF8")
            ),
            QuestionOption(
                id: "manual",
                title: "I track things manually (spreadsheets, notes)",
                symbolName: "doc.text.fill",
                accentColor: Color(hex: "#2A508B"),
                tintColor: Color(hex: "#E8EEF7")
            ),
            QuestionOption(
                id: "switching",
                title: "I use another app but want something better",
                symbolName: "arrow.triangle.2.circlepath",
                accentColor: Color(hex: "#1A7A4A"),
                tintColor: Color(hex: "#E4F5EC")
            )
        ]
    )

    static let financialGoal = OnboardingQuestion(
        eyebrow: "Goals",
        title: "What's your main\nfinancial goal\nright now?",
        subtitle: "We'll tailor your experience to match.",
        options: [
            QuestionOption(
                id: "saveMore",
                title: "Spend less, save more",
                symbolName: "banknote.fill",
                accentColor: Color.budgiePositive,
                tintColor: Color.budgiePositiveTint
            ),
            QuestionOption(
                id: "investMore",
                title: "Grow my investments",
                symbolName: "chart.line.uptrend.xyaxis",
                accentColor: Color(hex: "#2A508B"),
                tintColor: Color.budgieInvestTint
            ),
            QuestionOption(
                id: "getOutOfDebt",
                title: "Get out of debt",
                symbolName: "creditcard.fill",
                accentColor: Color.budgieNegative,
                tintColor: Color.budgieNegativeTint
            ),
            QuestionOption(
                id: "understandMoney",
                title: "Understand where my money goes",
                symbolName: "chart.pie.fill",
                accentColor: Color(hex: "#6B3FA0"),
                tintColor: Color(hex: "#F0EAF8")
            ),
            QuestionOption(
                id: "fullControl",
                title: "All of the above — I want full control",
                symbolName: "sparkles",
                accentColor: Color.budgieAmber,
                tintColor: Color.budgieAmber.opacity(0.12)
            )
        ]
    )
}
