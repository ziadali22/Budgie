import SwiftUI

// MARK: - Light background

struct OnboardingLightBackground: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.white
            Circle()
                .fill(Color(hex: "#ECD6FF").opacity(0.6))
                .frame(width: 260, height: 260)
                .blur(radius: 60)
                .offset(x: -60, y: -80)
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

// MARK: - Screen header (back + optional skip + segmented progress)

struct OnboardingScreenHeader: View {
    var backAction: (() -> Void)? = nil
    var skipAction: (() -> Void)? = nil
    var stepIndex: Int = 0
    var totalSteps: Int = 8

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                if let backAction {
                    Button(action: backAction) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Back")
                }
                Spacer()
                if let skipAction {
                    Button("Skip", action: skipAction)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Color(hex: "#AAAAAA"))
                }
            }

            OnboardingProgressCapsules(steps: totalSteps, currentStep: stepIndex)
        }
        .padding(.horizontal, 28)
        .padding(.top, 24)
        .padding(.bottom, 16)
    }
}

// MARK: - Segmented step capsules

private struct OnboardingProgressCapsules: View {
    let steps: Int
    let currentStep: Int

    @State private var hasAppeared = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<steps, id: \.self) { item in
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.black.opacity(0.1))
                            .frame(width: geo.size.width, height: 5)
                        Capsule()
                            .fill(Color.budgiePrimary)
                            .frame(
                                width: (item == 0 && !hasAppeared && !reduceMotion)
                                    ? 0
                                    : (currentStep >= item ? geo.size.width : 0),
                                height: 5
                            )
                            .animation(
                                reduceMotion ? .none : .easeInOut(duration: 0.35),
                                value: currentStep
                            )
                    }
                }
                .frame(height: 5)
                .onAppear {
                    guard item == 0 else { return }
                    withAnimation(reduceMotion ? .none : .easeInOut(duration: 0.35)) {
                        hasAppeared = true
                    }
                }
            }
        }
        .frame(height: 5)
    }
}

// MARK: - Serif italic wordmark

struct BudgieWordmark: View {
    var size: CGFloat = 22
    var color: Color = Color.budgiePrimary

    var body: some View {
        Text("Budgie")
            .font(.system(size: size, weight: .bold, design: .serif))
            .italic()
            .foregroundStyle(color)
            .tracking(-0.5)
    }
}

// MARK: - Primary CTA button

struct DarkCTA: View {
    let label: String
    var enabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button {
            HapticFeedbackManager.shared.medium()
            action()
        } label: {
            Text(label)
                .font(.system(size: 16, weight: .bold))
                .tracking(-0.3)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(enabled ? Color.budgiePrimary : Color.budgiePrimary.opacity(0.3))
                .clipShape(.rect(cornerRadius: 999))
                .shadow(color: enabled ? .black.opacity(0.18) : .clear, radius: 20, y: 4)
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .animation(.spring(duration: 0.22), value: enabled)
    }
}

// MARK: - Purple eyebrow label

struct EyebrowLabel: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.system(size: 10.5, weight: .bold))
            .tracking(1.4)
            .foregroundStyle(Color(hex: "#7528C8"))
    }
}

// MARK: - Micro animation

enum SlideDirection {
    case top, bottom, left, right
}

extension View {
    func onboardingEntrance(delay: Double = 0, direction: SlideDirection = .bottom, offset: CGFloat = 26) -> some View {
        modifier(MicroAnimationModifier(delay: delay, direction: direction, offsetAmount: offset))
    }
}

struct MicroAnimationModifier: ViewModifier {
    let delay: Double
    let direction: SlideDirection
    let offsetAmount: CGFloat

    @State private var isVisible = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var initialOffset: CGSize {
        guard !reduceMotion else { return .zero }
        switch direction {
        case .top:    return CGSize(width: 0, height: -offsetAmount)
        case .bottom: return CGSize(width: 0, height:  offsetAmount)
        case .left:   return CGSize(width: -offsetAmount, height: 0)
        case .right:  return CGSize(width:  offsetAmount, height: 0)
        }
    }

    func body(content: Content) -> some View {
        content
            .opacity(isVisible ? 1 : 0)
            .offset(isVisible ? .zero : initialOffset)
            .onAppear {
                guard !isVisible else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                    withAnimation(reduceMotion ? .none : .spring(response: 0.58, dampingFraction: 0.84)) {
                        isVisible = true
                    }
                }
            }
    }
}
