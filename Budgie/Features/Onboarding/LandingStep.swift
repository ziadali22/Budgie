import SwiftUI

struct LandingStep: View {
    let onGetStarted: () -> Void

    @State private var logoVisible = false
    @State private var headlineVisible = false
    @State private var buttonsVisible = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            GeometryReader { geo in
                Image("wp2")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height)
            }
            .ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Image("Budgie")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 30)
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 60)
                .opacity(logoVisible ? 1 : 0)
                .offset(y: logoVisible ? 0 : -10)

                Spacer()

                VStack(alignment: .leading, spacing: 18) {
                    Text("Manage your money with clarity.")
                        .font(.system(size: 46, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .tracking(-0.5)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Track expenses, income, and\ninvestments — all in one place.")
                        .font(.system(size: 20, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.7))
                        .lineSpacing(3)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .opacity(headlineVisible ? 1 : 0)
                .offset(y: headlineVisible ? 0 : 22)

                Spacer()

                VStack(spacing: 0) {
                    VStack(spacing: 12) {
                        Button(action: onGetStarted) {
                            HStack(spacing: 10) {
                                Image(systemName: "apple.logo")
                                    .font(.system(size: 18, weight: .medium))
                                Text("Continue with Apple")
                                    .font(.system(size: 18))
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(.black.opacity(0.6))
                            .clipShape(.rect(cornerRadius: 99))
                            .overlay {
                                Capsule()
                                    .stroke(.white.opacity(0.18), lineWidth: 1)
                            }
                        }
                        .buttonStyle(.plain)

                        Button(action: onGetStarted) {
                            HStack(spacing: 10) {
                                Image(.googleIcon)
                                    .resizable()
                                    .frame(width: 18, height: 18)
                                Text("Continue with Google")
                                    .font(.system(size: 18))
                                    .foregroundStyle(Color(hex: "#1F1F1F"))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(.white)
                            .clipShape(.rect(cornerRadius: 99))
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 20)

                    HStack(spacing: 8) {
                        Image(systemName: "lock.shield.fill")
                            .font(.system(size: 13))
                        Text("End-to-end encrypted")
                            .font(.system(size: 14))
                    }
                    .foregroundStyle(Color(hex: "#F3EDE6").opacity(0.8))
                    .padding(.top, 22)
                    .padding(.bottom, 44)
                }
                .opacity(buttonsVisible ? 1 : 0)
                .offset(y: buttonsVisible ? 0 : 24)
            }
        }
        .onAppear {
            let ease = Animation.easeOut(duration: 0.46)
            withAnimation(reduceMotion ? .none : ease.delay(0.1))  { logoVisible = true }
            withAnimation(reduceMotion ? .none : ease.delay(0.22)) { headlineVisible = true }
            withAnimation(reduceMotion ? .none : ease.delay(0.36)) { buttonsVisible = true }
        }
        .ignoresSafeArea(edges: .top)
    }
}


#Preview {
    LandingStep {
        
    }
}
