import SwiftUI
import UserNotifications
import LocalAuthentication

struct PermissionsStep: View {
    let onContinue: () -> Void

    @State private var notifOn = false
    @State private var faceIDOn = false

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 8) {
                    EyebrowLabel(text: "Set up")
                    Text("A few quick permissions.")
                        .font(.system(size: 28, weight: .heavy))
                        .tracking(-1.1)
                        .foregroundStyle(Color.budgiePrimary)
                    Text("You can change any of these later in Settings.")
                        .font(.system(size: 14.5))
                        .foregroundStyle(Color(hex: "#7A7A7A"))
                        .padding(.top, 4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 28)
                .padding(.top, 24)
                .padding(.bottom, 32)
                .onboardingEntrance(delay: 0.2)

                VStack(spacing: 10) {
                    PermissionToggleRow(
                        icon: "bell.fill",
                        title: "Notifications",
                        subtitle: "Bill reminders and spend alerts.",
                        isOn: $notifOn
                    )
                    .onboardingEntrance(delay: 0.4)

                    PermissionToggleRow(
                        icon: "faceid",
                        title: "Face ID",
                        subtitle: "Sign in fast, keep it private.",
                        isOn: $faceIDOn
                    )
                    .onboardingEntrance(delay: 0.6)
                }
                .padding(.horizontal, 28)
            }

            Spacer()

            DarkCTA(label: "Continue", action: onContinue)
                .padding(.horizontal, 28)
                .padding(.bottom, 40)
                .onboardingEntrance(delay: 0.8)
        }
        .onAppear(perform: syncExistingPermissions)
        .onChange(of: notifOn) { _, isOn in
            if isOn { requestNotifications() }
        }
        .onChange(of: faceIDOn) { _, isOn in
            if isOn { requestFaceID() }
        }
    }

    // Reflect already-granted permissions without triggering new requests
    private func syncExistingPermissions() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                if settings.authorizationStatus == .authorized { notifOn = true }
            }
        }
    }

    private func requestNotifications() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, _ in
            DispatchQueue.main.async { notifOn = granted }
        }
    }

    private func requestFaceID() {
        let ctx = LAContext()
        var err: NSError?
        guard ctx.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &err) else {
            faceIDOn = false
            return
        }
        ctx.evaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            localizedReason: "Enable Face ID for Budgie"
        ) { success, _ in
            DispatchQueue.main.async { faceIDOn = success }
        }
    }
}

private struct PermissionToggleRow: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 13)
                .fill(Color(hex: "#F0F0F0"))
                .frame(width: 42, height: 42)
                .overlay {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(Color.budgiePrimary)
                }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 14.5, weight: .bold))
                    .tracking(-0.3)
                    .foregroundStyle(Color.budgiePrimary)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundStyle(Color(hex: "#9A9A9A"))
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .tint(Color.budgiePrimary)
                .labelsHidden()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 15)
        .background(Color(hex: "#FAFAFA"))
        .clipShape(.rect(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black.opacity(0.06), lineWidth: 1)
        }
    }
}
