import SwiftUI

/// Top navigation bar: avatar + greeting on the left, notification bell on the right.
struct HeaderView: View {
    let user: UserProfile
    let notificationCount: Int
    let onNotificationsTap: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            // Avatar
            ZStack {
                Circle()
                    .fill(Color.budgiePrimary)
                Text(user.initials)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.95))
            }
            .frame(width: 38, height: 38)
            .accessibilityHidden(true)

            // Greeting
            VStack(alignment: .leading, spacing: 2) {
                Text("Good morning")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(Color.budgieSecondary)
                    .textCase(.uppercase)
                    .tracking(0.4)

                Text(user.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Color.budgiePrimary)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Good morning, \(user.name)")

            Spacer()

            // Notification bell
            Button(action: onNotificationsTap) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundStyle(Color.budgiePrimary)
                        .frame(width: 38, height: 38)
                        .background(Color.budgieCard)
                        .clipShape(Circle())
                        .overlay {
                            Circle().stroke(Color.budgieBorderMedium, lineWidth: 0.5)
                        }

                    if notificationCount > 0 {
                        Circle()
                            .fill(Color.budgieAmber)
                            .frame(width: 8, height: 8)
                            .overlay { Circle().stroke(Color.budgieCard, lineWidth: 2) }
                            .offset(x: -5, y: 5)
                    }
                }
            }
            .accessibilityLabel(
                notificationCount > 0
                    ? "\(notificationCount) notifications"
                    : "No notifications"
            )
            .sensoryFeedback(.selection, trigger: notificationCount)
        }
    }
}
