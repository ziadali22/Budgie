import SwiftUI

// MARK: - Single feature-highlight slide screen

struct OnboardingSlideView: View {
    let slideIndex: Int
    let onContinue: () -> Void

    private var data: SlideData { SlideData.all[slideIndex] }
    private var isLast: Bool { slideIndex == SlideData.all.count - 1 }

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0) {
                Group {
                    switch data.artType {
                    case .accounts:     ArtAccountsView()
                    case .categories:   ArtCategoriesView()
                    case .installments: ArtInstallmentsView()
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 240)
                .padding(.top, 16)
                .onboardingEntrance(delay: 0.3)

                VStack(alignment: .leading, spacing: 10) {
                    VStack(alignment: .leading, spacing: 10) {
                        EyebrowLabel(text: data.eyebrow)
                        Text(data.title)
                            .font(.system(size: 31, weight: .heavy))
                            .tracking(-1.2)
                            .lineSpacing(2)
                            .foregroundStyle(Color.budgiePrimary)
                            
                    }
                    .onboardingEntrance(delay: 0.6)

                    
                    Text(data.description)
                        .font(.system(size: 15))
                        .foregroundStyle(Color(hex: "#6A6A6A"))
                        .lineSpacing(4)
                        .onboardingEntrance(delay: 0.8)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 28)
                .padding(.top, 32)
            }

            Spacer()

            DarkCTA(
                label: isLast ? "Get started" : "Continue",
                action: onContinue
            )
            .padding(.horizontal, 28)
            .padding(.bottom, 44)
            .onboardingEntrance(delay: 1)
        }
    }
}

// MARK: - Slide data

private enum SlideArtType { case accounts, categories, installments }

private struct SlideData {
    let eyebrow: String
    let title: String
    let description: String
    let artType: SlideArtType

    static let all: [SlideData] = [
        SlideData(
            eyebrow: "One view",
            title: "Every account\nin one place.",
            description: "Main, Debit, Credit, Savings, and Joint — switch instantly with a tap.",
            artType: .accounts
        ),
        SlideData(
            eyebrow: "Stay ahead",
            title: "Know where\nyour money goes.",
            description: "Categories learn your habits and flag anything that drifts off track.",
            artType: .categories
        ),
        SlideData(
            eyebrow: "Plan ahead",
            title: "Installments,\nhandled.",
            description: "See what you owe, when it's due, and pay in one tap.",
            artType: .installments
        ),
    ]
}

// MARK: - Art: Overlapping bank cards

private struct ArtAccountsView: View {
    private struct CardSpec {
        let gradient: [Color]; let number: String; let label: String
        let rotation: Double; let offsetX: CGFloat; let offsetY: CGFloat
    }
    private let specs: [CardSpec] = [
        CardSpec(gradient: [Color(hex: "#1A3A2E"), Color(hex: "#2D6A52")], number: "•• 0148", label: "Credit",  rotation:  5.0, offsetX: -27, offsetY:  28),
        CardSpec(gradient: [Color(hex: "#2D1B69"), Color(hex: "#4A2C9A")], number: "•• 7733", label: "Savings", rotation:  0.0, offsetX:  -5, offsetY:   2),
        CardSpec(gradient: [Color(hex: "#1A1A2E"), Color(hex: "#16213E")], number: "•• 4291", label: "Main",    rotation: -5.0, offsetX:  18, offsetY: -24),
    ]

    @State private var fanned = false

    var body: some View {
        ZStack {
            ForEach(specs.indices, id: \.self) { i in
                bankCard(spec: specs[i], index: i, isFront: i == specs.count - 1)
            }
        }
        .frame(width: 260, height: 200)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
                fanned = true
            }
        }
    }

    private func bankCard(spec: CardSpec, index: Int, isFront: Bool) -> some View {
        RoundedRectangle(cornerRadius: 18)
            .fill(LinearGradient(colors: spec.gradient, startPoint: .topLeading, endPoint: .bottomTrailing))
            .frame(width: 195, height: 120)
            .overlay(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(LinearGradient(colors: [Color(hex: "#D4A840"), Color(hex: "#B8881A")], startPoint: .top, endPoint: .bottom))
                    .frame(width: 26, height: 20)
                    .padding(.leading, 16).padding(.top, 14)
            }
            .overlay(alignment: .topTrailing) {
                Text(spec.label)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.6))
                    .tracking(0.4)
                    .padding(.trailing, 16).padding(.top, 14)
            }
            .overlay(alignment: .bottomLeading) {
                Text(spec.number)
                    .font(.system(size: 10.5, weight: .semibold).monospacedDigit())
                    .foregroundStyle(.white.opacity(0.8))
                    .tracking(1.5)
                    .padding(.leading, 16).padding(.bottom, 12)
            }
            .overlay(alignment: .bottomTrailing) {
                Text("VISA")
                    .font(.system(size: 13, weight: .heavy))
                    .italic()
                    .foregroundStyle(.white.opacity(0.9))
                    .padding(.trailing, 16).padding(.bottom, 10)
            }
            .rotationEffect(.degrees(fanned ? spec.rotation : 0))
            .offset(x: fanned ? spec.offsetX : 0, y: fanned ? spec.offsetY : 0)
            .animation(
                .spring(response: 0.72, dampingFraction: 0.68).delay(Double(index) * 0.10),
                value: fanned
            )
            .shadow(color: isFront ? .black.opacity(0.32) : .black.opacity(0.18),
                    radius: isFront ? 25 : 10, y: isFront ? 12 : 4)
    }
}

// MARK: - Art: Category breakdown card

private struct ArtCategoriesView: View {
    private struct Cat {
        let label: String; let pct: CGFloat
        let bg: Color; let fg: Color; let amt: String
    }
    private let cats: [Cat] = [
        Cat(label: "Housing",   pct: 0.45, bg: Color(hex: "#F9EDD8"), fg: Color(hex: "#8B4A20"), amt: "4,900"),
        Cat(label: "Groceries", pct: 0.19, bg: Color(hex: "#DFF5E6"), fg: Color(hex: "#2A7840"), amt: "2,061"),
        Cat(label: "Transport", pct: 0.13, bg: Color(hex: "#E0EDFF"), fg: Color(hex: "#2A508B"), amt: "1,432"),
        Cat(label: "Dining",    pct: 0.14, bg: Color(hex: "#FAF0E0"), fg: Color(hex: "#7A4820"), amt: "1,592"),
    ]

    @State private var animated = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("This month".uppercased())
                .font(.system(size: 10.5, weight: .bold))
                .tracking(0.7)
                .foregroundStyle(Color(hex: "#8A8A8A"))
                .padding(.bottom, 10)

            ForEach(cats.indices, id: \.self) { i in
                let cat = cats[i]
                HStack(spacing: 10) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(cat.bg)
                        .frame(width: 32, height: 32)
                        .overlay {
                            Text(String(cat.label.prefix(1)))
                                .font(.system(size: 13, weight: .heavy))
                                .foregroundStyle(cat.fg)
                        }
                        .scaleEffect(animated ? 1 : 0.01)
                        .animation(
                            .spring(response: 0.5, dampingFraction: 0.62).delay(0.45 + Double(i) * 0.09),
                            value: animated
                        )
                    VStack(alignment: .leading, spacing: 4) {
                        Text(cat.label)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Color(hex: "#1A1A1A"))
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.black.opacity(0.06)).frame(height: 3)
                                Capsule()
                                    .fill(cat.fg)
                                    .frame(width: animated ? geo.size.width * cat.pct * 1.9 : 0, height: 3)
                                    .animation(
                                        .spring(response: 0.7, dampingFraction: 0.82).delay(0.55 + Double(i) * 0.09),
                                        value: animated
                                    )
                            }
                        }
                        .frame(height: 3)
                    }
                    Text(cat.amt)
                        .font(.system(size: 11.5, weight: .semibold).monospacedDigit())
                        .foregroundStyle(Color(hex: "#4A4A4A"))
                }
                .padding(.vertical, 7)
                if i < cats.count - 1 {
                    Divider().opacity(0.5)
                }
            }
        }
        .padding(14)
        .frame(width: 284)
        .background(Color.white)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22).stroke(Color.black.opacity(0.07), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.08), radius: 32, y: 8)
        .onAppear {
            animated = true
        }
    }
}

// MARK: - Art: Installments card

private struct ArtInstallmentsView: View {
    @State private var animated = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 22).fill(Color(hex: "#0F0F0F"))
            Ellipse()
                .fill(Color(hex: "#D4A840").opacity(0.28))
                .frame(width: 160, height: 160)
                .blur(radius: 35)
                .offset(x: 60, y: -50)

            VStack(alignment: .leading, spacing: 0) {
                Text("Total owed".uppercased())
                    .font(.system(size: 10, weight: .bold))
                    .tracking(0.8)
                    .foregroundStyle(.white.opacity(0.5))
                    .opacity(animated ? 1 : 0)
                    .animation(.easeOut(duration: 0.3).delay(0.35), value: animated)

                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text("14,820")
                        .font(.system(size: 28, weight: .heavy).monospacedDigit())
                        .foregroundStyle(.white)
                    Text(".00")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.35))
                }
                .padding(.top, 4)
                .opacity(animated ? 1 : 0)
                .offset(y: animated ? 0 : 6)
                .animation(.spring(response: 0.5, dampingFraction: 0.8).delay(0.42), value: animated)

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(.white.opacity(0.08)).frame(height: 5)
                        Capsule()
                            .fill(LinearGradient(
                                colors: [Color(hex: "#D4A840"), Color(hex: "#B8881A")],
                                startPoint: .leading, endPoint: .trailing
                            ))
                            .frame(width: animated ? geo.size.width * 0.30 : 0, height: 5)
                            .animation(.spring(response: 0.9, dampingFraction: 0.78).delay(0.58), value: animated)
                    }
                }
                .frame(height: 5)
                .padding(.top, 14)

                HStack {
                    Text("30% paid")
                    Spacer()
                    Text("Due Jun 8")
                }
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(.white.opacity(0.38))
                .padding(.top, 4)
                .opacity(animated ? 1 : 0)
                .animation(.easeOut(duration: 0.3).delay(0.72), value: animated)

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Next payment".uppercased())
                            .font(.system(size: 10, weight: .bold))
                            .tracking(0.6)
                            .foregroundStyle(.white.opacity(0.45))
                        Text("2,470")
                            .font(.system(size: 16, weight: .bold).monospacedDigit())
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Text("Pay now")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Color(hex: "#0F0F0F"))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.white)
                        .clipShape(.rect(cornerRadius: 999))
                }
                .padding(.top, 12)
                .opacity(animated ? 1 : 0)
                .offset(y: animated ? 0 : 6)
                .animation(.spring(response: 0.5, dampingFraction: 0.8).delay(0.82), value: animated)
            }
            .padding(20)
        }
        .frame(width: 284, height: 160)
        .shadow(color: .black.opacity(0.22), radius: 40, y: 16)
        .onAppear { animated = true }
    }
}
