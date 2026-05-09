import SwiftUI

struct ProfileView: View {

    @State private var viewModel: ProfileViewModel
    @Environment(\.dismiss) private var dismiss

    init(viewModel: ProfileViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            Color.budgieBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    navBar

                    profileHeader
                        .padding(.top, 4)

                    if viewModel.premiumStatus.isPremium {
                        premiumStatusBanner
                            .padding(.top, 20)
                    } else {
                        premiumUpgradeBanner
                            .padding(.top, 20)
                    }

                    accountSection
                        .padding(.top, 28)

                    subscriptionSection
                        .padding(.top, 20)

                    dataSection
                        .padding(.top, 20)

                    appSection
                        .padding(.top, 20)

                    dangerSection
                        .padding(.top, 20)

                    versionFooter
                        .padding(.top, 32)

                    Spacer().frame(height: 48)
                }
                .padding(.horizontal, 20)
            }
            .scrollIndicators(.hidden)
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $viewModel.isPremiumSheetPresented) {
            PremiumPaywallView(
                selectedCycle: $viewModel.selectedBillingCycle,
                onUpgrade: viewModel.handleUpgrade,
                onDismiss: viewModel.closePremiumSheet
            )
            .presentationDetents([.large])
            .presentationDragIndicator(.hidden)
            .presentationCornerRadius(28)
            .presentationBackground(Color.budgieCard)
        }
        .confirmationDialog(
            "Sign out of Budgie?",
            isPresented: $viewModel.isSignOutConfirmPresented,
            titleVisibility: .visible
        ) {
            Button("Sign Out", role: .destructive) { }
            Button("Cancel", role: .cancel) { }
        }
    }

    // MARK: - Nav bar

    private var navBar: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                HStack(spacing: 5) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 13, weight: .semibold))
                    Text("Back")
                        .font(.system(size: 15, weight: .medium))
                }
                .foregroundStyle(Color.budgieAccent)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Go back")

            Spacer()

            Text("Profile")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Color.budgiePrimary)

            Spacer()

            // Balance the title centering
            HStack(spacing: 5) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 13, weight: .semibold))
                Text("Back")
                    .font(.system(size: 15, weight: .medium))
            }
            .opacity(0)
            .accessibilityHidden(true)
        }
        .padding(.top, 16)
        .padding(.bottom, 10)
    }

    // MARK: - Profile header

    private var profileHeader: some View {
        VStack(spacing: 16) {
            ZStack {
                // Outer ring
                Circle()
                    .stroke(Color.budgiePrimary.opacity(0.08), lineWidth: 1.5)
                    .frame(width: 88, height: 88)

                Circle()
                    .fill(Color.budgiePrimary)
                    .frame(width: 80, height: 80)

                Text(viewModel.user.initials)
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.95))
            }

            VStack(spacing: 6) {
                Text(viewModel.user.name)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(Color.budgiePrimary)
                    .tracking(-0.5)

                planBadge
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .background(Color.budgieCard)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.budgieBorder, lineWidth: 0.5)
        }
        .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
    }

    private var planBadge: some View {
        HStack(spacing: 5) {
            if viewModel.premiumStatus.isPremium {
                Image(systemName: "crown.fill")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(Color.budgieAmber)
            }
            Text(viewModel.premiumStatus.planLabel)
                .font(.system(size: 11.5, weight: .semibold))
                .foregroundStyle(
                    viewModel.premiumStatus.isPremium ? Color.budgieAmber : Color.budgieSecondary
                )
                .tracking(0.2)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 5)
        .background(
            viewModel.premiumStatus.isPremium
                ? Color.budgieAmber.opacity(0.1)
                : Color.budgieWarmCream
        )
        .clipShape(Capsule())
        .overlay {
            Capsule()
                .stroke(
                    viewModel.premiumStatus.isPremium
                        ? Color.budgieAmber.opacity(0.3)
                        : Color.budgieBorderMedium,
                    lineWidth: 0.5
                )
        }
    }

    // MARK: - Premium upgrade banner (free users)

    private var premiumUpgradeBanner: some View {
        Button(action: viewModel.openPremiumSheet) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.budgieAmber.opacity(0.14))
                        .frame(width: 46, height: 46)
                    Image(systemName: "crown.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color.budgieAmber)
                }

                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text("Budgie Premium")
                            .font(.system(size: 14.5, weight: .semibold))
                            .foregroundStyle(Color.budgiePrimary)
                        Text("NEW")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(Color.budgieAmber)
                            .tracking(0.5)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 2)
                            .background(Color.budgieAmber.opacity(0.12))
                            .clipShape(Capsule())
                    }
                    Text("Insights, exports & more — from EGP 34/mo")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color.budgieSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                }

                Spacer(minLength: 4)

                Image(systemName: "chevron.right")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.budgieAmber.opacity(0.6))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Color.budgieAmber.opacity(0.06))
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Color.budgieAmber.opacity(0.28), lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Upgrade to Budgie Premium. Tap to see plans.")
    }

    // MARK: - Premium status banner (premium users)

    private var premiumStatusBanner: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.budgieAmber.opacity(0.14))
                    .frame(width: 46, height: 46)
                Image(systemName: "crown.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.budgieAmber)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("Budgie Premium")
                    .font(.system(size: 14.5, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)
                if let renewsAt = viewModel.premiumStatus.renewsAt {
                    Text("Renews \(renewsAt.formatted(.dateTime.month(.abbreviated).day().year()))")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.budgieSecondary)
                }
            }

            Spacer()

            Text("Active")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color.budgiePositive)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Color.budgiePositiveTint)
                .clipShape(Capsule())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.budgieAmber.opacity(0.06))
        .clipShape(.rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.budgieAmber.opacity(0.28), lineWidth: 1)
        }
    }

    // MARK: - Sections

    private var accountSection: some View {
        ProfileSettingsSection(title: "Account") {
            ProfileSettingsRow(
                icon: "person.fill",
                iconBg: Color.catIndexBg,
                iconFg: Color.catIndexFg,
                label: "Edit Profile",
                disclosure: true
            )
            ProfileSettingsRow(
                icon: "banknote",
                iconBg: Color.catSalaryBg,
                iconFg: Color.catSalaryFg,
                label: "Currency",
                subtitle: "EGP",
                disclosure: true,
                isLast: true
            )
        }
    }

    private var subscriptionSection: some View {
        ProfileSettingsSection(title: "Subscription") {
            if viewModel.premiumStatus.isPremium {
                ProfileSettingsRow(
                    icon: "crown.fill",
                    iconBg: Color.budgieAmber.opacity(0.12),
                    iconFg: Color.budgieAmber,
                    label: "Manage Subscription",
                    disclosure: true
                )
                ProfileSettingsRow(
                    icon: "sparkles",
                    iconBg: Color.catOtherBg,
                    iconFg: Color.catOtherFg,
                    label: "Premium Features",
                    disclosure: true,
                    isLast: true
                )
            } else {
                ProfileSettingsRow(
                    icon: "crown.fill",
                    iconBg: Color.budgieAmber.opacity(0.12),
                    iconFg: Color.budgieAmber,
                    label: "Upgrade to Premium",
                    labelColor: Color.budgieAmber,
                    disclosure: true,
                    isLast: true,
                    onTap: viewModel.openPremiumSheet
                )
            }
        }
    }

    private var dataSection: some View {
        ProfileSettingsSection(title: "Data") {
            ProfileSettingsRow(
                icon: "creditcard.fill",
                iconBg: Color.catTransportBg,
                iconFg: Color.catTransportFg,
                label: "Connected Accounts",
                subtitle: "\(viewModel.accountCount) accounts",
                disclosure: true
            )
            ProfileSettingsRow(
                icon: "square.and.arrow.up",
                iconBg: Color.catGroceriesBg,
                iconFg: Color.catGroceriesFg,
                label: "Export Data",
                disclosure: true,
                isLast: true
            )
        }
    }

    private var appSection: some View {
        ProfileSettingsSection(title: "App") {
            ProfileSettingsRow(
                icon: "bell.fill",
                iconBg: Color.budgieNegativeTint,
                iconFg: Color.budgieNegative,
                label: "Notifications",
                disclosure: true
            )
            ProfileSettingsRow(
                icon: "star.fill",
                iconBg: Color.budgieAmber.opacity(0.12),
                iconFg: Color.budgieAmber,
                label: "Rate Budgie",
                disclosure: true
            )
            ProfileSettingsRow(
                icon: "lock.shield.fill",
                iconBg: Color.catIndexBg,
                iconFg: Color.catIndexFg,
                label: "Privacy Policy",
                disclosure: true
            )
            ProfileSettingsRow(
                icon: "doc.text.fill",
                iconBg: Color.budgieWarmCream,
                iconFg: Color.budgieTertiary,
                label: "Terms of Service",
                disclosure: true,
                isLast: true
            )
        }
    }

    private var dangerSection: some View {
        ProfileSettingsSection(title: nil) {
            ProfileSettingsRow(
                icon: "rectangle.portrait.and.arrow.right",
                iconBg: Color.budgieNegativeTint,
                iconFg: Color.budgieNegative,
                label: "Sign Out",
                labelColor: Color.budgieNegative,
                onTap: viewModel.confirmSignOut
            )
            ProfileSettingsRow(
                icon: "trash.fill",
                iconBg: Color.budgieNegativeTint,
                iconFg: Color.budgieNegative,
                label: "Delete Account",
                labelColor: Color.budgieNegative,
                isLast: true
            )
        }
    }

    // MARK: - Version footer

    private var versionFooter: some View {
        VStack(spacing: 5) {
            Text("budgie")
                .font(.system(size: 16, weight: .bold, design: .serif).italic())
                .foregroundStyle(Color.budgieTertiary)
            Text("Version 1.0.0 · Made in Cairo")
                .font(.system(size: 11.5))
                .foregroundStyle(Color.budgieTertiary)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Settings section container

private struct ProfileSettingsSection<Content: View>: View {
    let title: String?
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(spacing: 0) {
            if let title {
                HStack {
                    Text(title)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary)
                        .textCase(.uppercase)
                        .tracking(0.6)
                    Spacer()
                }
                .padding(.horizontal, 4)
                .padding(.bottom, 10)
            }

            VStack(spacing: 0) {
                content()
            }
            .background(Color.budgieCard)
            .clipShape(.rect(cornerRadius: 22))
            .overlay {
                RoundedRectangle(cornerRadius: 22)
                    .stroke(Color.budgieBorder, lineWidth: 0.5)
            }
            .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
        }
    }
}

// MARK: - Settings row

private struct ProfileSettingsRow: View {
    let icon: String
    let iconBg: Color
    let iconFg: Color
    let label: String
    var labelColor: Color = Color.budgiePrimary
    var subtitle: String? = nil
    var disclosure: Bool = false
    var isLast: Bool = false
    var onTap: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            Button {
                onTap?()
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(iconFg)
                        .frame(width: 36, height: 36)
                        .background(iconBg)
                        .clipShape(.rect(cornerRadius: 10))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(label)
                            .font(.system(size: 14.5, weight: .semibold))
                            .foregroundStyle(labelColor)

                        if let subtitle {
                            Text(subtitle)
                                .font(.system(size: 12))
                                .foregroundStyle(Color.budgieSecondary)
                        }
                    }

                    Spacer(minLength: 0)

                    if disclosure {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Color.budgieSecondary.opacity(0.35))
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 14)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if !isLast {
                Divider()
                    .padding(.leading, 14 + 36 + 14)
            }
        }
        .background(Color.budgieCard)
    }
}
