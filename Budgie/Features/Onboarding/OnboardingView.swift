import SwiftUI

// MARK: - Shared form data

@Observable
@MainActor
final class OnboardingFormData {
    var userName = ""
    var currency = Locale.current.currency?.identifier ?? "USD"
    var financesDescriptionID: String? = nil
    var financialGoalID: String? = nil
    var accountDrafts: [AccountDraft] = [AccountDraft()]
}

// MARK: - Navigation destinations

enum OnboardingDestination: Hashable {
    case landing, slide1, slide2, slide3, permissions, profile, financesDescription, goal, connect
}

// MARK: - Coordinator

struct OnboardingView: View {
    let onComplete: () -> Void

    @State private var stack: [OnboardingDestination] = [.landing]
    @State private var formData = OnboardingFormData()
    @State private var showScanning = false

    private var current: OnboardingDestination { stack.last! }

    var body: some View {
        ZStack {
            OnboardingLightBackground()

            VStack(spacing: 0) {
                // Persistent header — stays fixed while only the content below transitions
                if current != .landing {
                    OnboardingScreenHeader(
                        backAction: pop,
                        skipAction: skipAction(for: current),
                        stepIndex:  stepIndexValue(for: current)
                    )
                }

                ZStack {
                    contentView(for: current)
                        .id(current)
                        .transition(.asymmetric(insertion: .opacity, removal: .identity))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            // LandingStep is full-screen and overlays everything
            if current == .landing {
                LandingStep { push(.slide1) }
                    .transition(.asymmetric(
                        insertion: .opacity,
                        removal: .opacity.combined(with: .scale(scale: 1.06, anchor: .center))
                    ))
            }

            // Scanning animation overlays everything after connect step
            if showScanning {
                OnboardingScanningAnimation(onComplete: onComplete)
                    .transition(.opacity)
                    .zIndex(10)
            }
        }
        .animation(
            current == .landing
                ? .spring(response: 0.55, dampingFraction: 0.82)
                : .spring(response: 0.90, dampingFraction: 0.92),
            value: current
        )
    }

    @ViewBuilder
    private func contentView(for destination: OnboardingDestination) -> some View {
        switch destination {
        case .landing:
            Color.clear
        case .slide1:
            OnboardingSlideView(slideIndex: 0, onContinue: { push(.slide2) })
        case .slide2:
            OnboardingSlideView(slideIndex: 1, onContinue: { push(.slide3) })
        case .slide3:
            OnboardingSlideView(slideIndex: 2, onContinue: { push(.permissions) })
        case .permissions:
            PermissionsStep(onContinue: { push(.profile) })
        case .profile:
            ProfileStep(formData: formData, onContinue: { push(.financesDescription) })
        case .financesDescription:
            QuestionStep(
                question: .financesDescription,
                selectedID: formData.financesDescriptionID,
                onSelect: { formData.financesDescriptionID = $0 },
                onContinue: { push(.goal) }
            )
        case .goal:
            QuestionStep(
                question: .financialGoal,
                selectedID: formData.financialGoalID,
                onSelect: { formData.financialGoalID = $0 },
                onContinue: { push(.connect) }
            )
        case .connect:
            ConnectStep(formData: formData, onContinue: {
                persistOnboarding()
                withAnimation(.easeInOut(duration: 0.38)) { showScanning = true }
            })
        }
    }

    private func skipAction(for destination: OnboardingDestination) -> (() -> Void)? {
        switch destination {
        case .slide1, .slide2:        return { push(.permissions) }
        case .financesDescription:    return { push(.goal) }
        case .goal:                   return { push(.connect) }
        case .connect:                return { persistOnboarding(); withAnimation(.easeInOut(duration: 0.38)) { showScanning = true } }
        default:               return nil
        }
    }

    private func stepIndexValue(for destination: OnboardingDestination) -> Int {
        switch destination {
        case .landing:              return 0
        case .slide1:               return 0
        case .slide2:               return 1
        case .slide3:               return 2
        case .permissions:          return 3
        case .profile:              return 4
        case .financesDescription:  return 5
        case .goal:                 return 6
        case .connect:              return 7
        }
    }

    private func push(_ destination: OnboardingDestination) {
        HapticFeedbackManager.shared.light()
        withAnimation(.spring(response: 0.90, dampingFraction: 0.92)) {
            stack.append(destination)
        }
    }

    private func pop() {
        guard stack.count > 1 else { return }
        HapticFeedbackManager.shared.light()
        withAnimation(.spring(response: 0.90, dampingFraction: 0.92)) {
            stack.removeLast()
        }
    }

    private func persistOnboarding() {
        let userName = formData.userName.trimmingCharacters(in: .whitespaces)
        let entries = formData.accountDrafts
            .filter { !$0.bankName.trimmingCharacters(in: .whitespaces).isEmpty }
            .map { draft -> AccountEntry in
                let name = draft.bankName.trimmingCharacters(in: .whitespaces)
                let shortName = draft.bankName.split(separator: " ").first.map(String.init) ?? "Account"
                return AccountEntry(
                    id: UUID().uuidString,
                    iconRaw: AccountIcon.main.rawValue,
                    shortName: shortName.isEmpty ? "Account" : shortName,
                    name: name.isEmpty ? "My Account" : name,
                    balance: Double(draft.balance) ?? 0
                )
            }
        let accounts: [AccountEntry] = entries.isEmpty
            ? [AccountEntry(id: UUID().uuidString, iconRaw: AccountIcon.main.rawValue, shortName: "Account", name: "My Account", balance: 0)]
            : entries
        OnboardingService.save(
            OnboardingData(
                userName: userName,
                currency: formData.currency,
                financesDescriptionID: formData.financesDescriptionID,
                financialGoalID: formData.financialGoalID,
                accounts: accounts
            )
        )
    }
}
