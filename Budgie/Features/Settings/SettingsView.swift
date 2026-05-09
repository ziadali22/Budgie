import SwiftUI

// MARK: - Root view

struct SettingsView: View {

    @State private var viewModel: SettingsViewModel
    @Environment(\.diContainer) private var container

    // Persisted preferences (cannot live in @Observable per SwiftUI guidelines)
    @AppStorage("budgie_notifications_enabled") private var notificationsEnabled = true
    @AppStorage("budgie_faceid_enabled") private var faceIDEnabled = true

    init(viewModel: SettingsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            Color.budgieBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    TabScreenHeader(title: "Settings")

                    SettingsProfileCard(viewModel: viewModel)
                        .padding(.top, 4)

                    preferencesSection
                        .padding(.top, 28)

                    dataSection
                        .padding(.top, 20)

                    supportSection
                        .padding(.top, 20)

                    aboutSection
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
        .sheet(isPresented: $viewModel.isProfilePresented) {
            ProfileView(viewModel: container.makeProfileViewModel())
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

    // MARK: - Preferences section

    private var preferencesSection: some View {
        SettingsSection(title: "Preferences") {
            SettingsToggleRow(
                icon: "bell.fill",
                iconBg: Color.budgieNegativeTint,
                iconFg: Color.budgieNegative,
                label: "Notifications",
                isOn: $notificationsEnabled
            )
            SettingsToggleRow(
                icon: "faceid",
                iconBg: Color.catIndexBg,
                iconFg: Color.catIndexFg,
                label: "Face ID",
                isOn: $faceIDEnabled,
                isLast: true
            )
        }
    }

    // MARK: - Data section

    private var dataSection: some View {
        SettingsSection(title: "Currency & Data") {
            SettingsNavRow(
                icon: "banknote",
                iconBg: Color.catSalaryBg,
                iconFg: Color.catSalaryFg,
                label: "Currency",
                subtitle: viewModel.user.currency
            )
            SettingsNavRow(
                icon: "creditcard.fill",
                iconBg: Color.catTransportBg,
                iconFg: Color.catTransportFg,
                label: "Connected Accounts",
                subtitle: "\(viewModel.accountCount) accounts"
            )
            SettingsNavRow(
                icon: "square.and.arrow.up",
                iconBg: Color.catGroceriesBg,
                iconFg: Color.catGroceriesFg,
                label: "Export Data",
                isLast: true
            )
        }
    }

    // MARK: - Support section

    private var supportSection: some View {
        SettingsSection(title: "Support") {
            SettingsNavRow(
                icon: "questionmark.circle.fill",
                iconBg: Color.catIndexBg,
                iconFg: Color.catIndexFg,
                label: "Help & FAQ"
            )
            SettingsNavRow(
                icon: "star.fill",
                iconBg: Color.budgieAmber.opacity(0.12),
                iconFg: Color.budgieAmber,
                label: "Rate Budgie"
            )
            SettingsNavRow(
                icon: "square.and.arrow.up.fill",
                iconBg: Color.budgieAccent.opacity(0.12),
                iconFg: Color.budgieAccent,
                label: "Share with Friends",
                isLast: true
            )
        }
    }

    // MARK: - About section

    private var aboutSection: some View {
        SettingsSection(title: "About") {
            SettingsNavRow(
                icon: "lock.shield.fill",
                iconBg: Color.catIndexBg,
                iconFg: Color.catIndexFg,
                label: "Privacy Policy"
            )
            SettingsNavRow(
                icon: "doc.text.fill",
                iconBg: Color.budgieWarmCream,
                iconFg: Color.budgieTertiary,
                label: "Terms of Service"
            )
            SettingsInfoRow(
                icon: "info.circle.fill",
                iconBg: Color.budgieBackground,
                iconFg: Color.budgieSecondary,
                label: "Version",
                value: "1.0.0",
                isLast: true
            )
        }
    }

    // MARK: - Danger section

    private var dangerSection: some View {
        SettingsSection(title: nil) {
            SettingsNavRow(
                icon: "rectangle.portrait.and.arrow.right",
                iconBg: Color.budgieNegativeTint,
                iconFg: Color.budgieNegative,
                label: "Sign Out",
                labelColor: Color.budgieNegative,
                isLast: true,
                action: viewModel.confirmSignOut
            )
        }
    }

    // MARK: - Footer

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

// MARK: - Profile mini card

private struct SettingsProfileCard: View {

    let viewModel: SettingsViewModel

    var body: some View {
        Button(action: viewModel.openProfile) {
            HStack(spacing: 14) {
                // Avatar
                ZStack {
                    Circle().fill(Color.budgiePrimary)
                    Text(viewModel.user.initials)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.95))
                }
                .frame(width: 52, height: 52)

                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.user.name)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(Color.budgiePrimary)
                        .tracking(-0.3)

                    HStack(spacing: 5) {
                        if viewModel.premiumStatus.isPremium {
                            Image(systemName: "crown.fill")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundStyle(Color.budgieAmber)
                        }
                        Text(viewModel.premiumStatus.planLabel)
                            .font(.system(size: 11.5, weight: .semibold))
                            .foregroundStyle(
                                viewModel.premiumStatus.isPremium
                                    ? Color.budgieAmber
                                    : Color.budgieSecondary
                            )
                    }
                    .padding(.horizontal, 9)
                    .padding(.vertical, 3)
                    .background(
                        viewModel.premiumStatus.isPremium
                            ? Color.budgieAmber.opacity(0.1)
                            : Color.budgieWarmCream
                    )
                    .clipShape(Capsule())
                    .overlay {
                        Capsule().stroke(
                            viewModel.premiumStatus.isPremium
                                ? Color.budgieAmber.opacity(0.3)
                                : Color.budgieBorderMedium,
                            lineWidth: 0.5
                        )
                    }
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Color.budgieSecondary.opacity(0.4))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
            .background(Color.budgieCard)
            .clipShape(.rect(cornerRadius: 22))
            .overlay {
                RoundedRectangle(cornerRadius: 22)
                    .stroke(Color.budgieBorder, lineWidth: 0.5)
            }
            .shadow(color: .black.opacity(0.03), radius: 10, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Edit profile for \(viewModel.user.name), \(viewModel.premiumStatus.planLabel) plan")
    }
}

// MARK: - Section container

private struct SettingsSection<Content: View>: View {

    let title: String?
    @ViewBuilder let content: Content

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
                content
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

// MARK: - Navigation row

private struct SettingsNavRow: View {

    let icon: String
    let iconBg: Color
    let iconFg: Color
    let label: String
    var labelColor: Color = Color.budgiePrimary
    var subtitle: String? = nil
    var isLast: Bool = false
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            Button(action: { action?() }) {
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

                    Image(systemName: "chevron.right")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(Color.budgieSecondary.opacity(0.35))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 14)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(subtitle != nil ? "\(label), \(subtitle!)" : label)

            if !isLast { Divider().padding(.leading, 64) }
        }
        .background(Color.budgieCard)
    }
}

// MARK: - Toggle row

private struct SettingsToggleRow: View {

    let icon: String
    let iconBg: Color
    let iconFg: Color
    let label: String
    @Binding var isOn: Bool
    var isLast: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(iconFg)
                    .frame(width: 36, height: 36)
                    .background(iconBg)
                    .clipShape(.rect(cornerRadius: 10))

                Text(label)
                    .font(.system(size: 14.5, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)

                Spacer(minLength: 0)

                Toggle(label, isOn: $isOn)
                    .labelsHidden()
                    .tint(Color.budgieAccent)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .accessibilityLabel(label)

            if !isLast { Divider().padding(.leading, 64) }
        }
        .background(Color.budgieCard)
    }
}

// MARK: - Info row (no tap, shows static value)

private struct SettingsInfoRow: View {

    let icon: String
    let iconBg: Color
    let iconFg: Color
    let label: String
    let value: String
    var isLast: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(iconFg)
                    .frame(width: 36, height: 36)
                    .background(iconBg)
                    .clipShape(.rect(cornerRadius: 10))

                Text(label)
                    .font(.system(size: 14.5, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)

                Spacer(minLength: 0)

                Text(value)
                    .font(.system(size: 13, weight: .medium).monospacedDigit())
                    .foregroundStyle(Color.budgieSecondary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(label): \(value)")

            if !isLast { Divider().padding(.leading, 64) }
        }
        .background(Color.budgieCard)
    }
}
