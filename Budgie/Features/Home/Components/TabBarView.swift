import SwiftUI

/// Frosted-glass bottom tab bar: Home, Bills, Insight, Settings.
struct TabBarView: View {
    let activeTab: HomeTab
    let onSelect: (HomeTab) -> Void

    var body: some View {
        HStack(spacing: 0) {
            ForEach(HomeTab.allCases, id: \.self) { tab in
                TabBarItem(
                    tab: tab,
                    isActive: activeTab == tab,
                    onTap: { onSelect(tab) }
                )
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 8)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .stroke(Color.white.opacity(0.65), lineWidth: 0.8)
        }
        .shadow(color: .black.opacity(0.10), radius: 24, x: 0, y: 8)
        .padding(.horizontal, 24)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Tab item

private struct TabBarItem: View {
    let tab: HomeTab
    let isActive: Bool
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            VStack(spacing: 4) {
                Image(systemName: isActive ? tab.filledSymbolName : tab.symbolName)
                    .font(.system(size: 22, weight: isActive ? .semibold : .regular))
                    .foregroundStyle(isActive ? Color.budgiePrimary : Color(hex: "#A3A3A3"))
                    .animation(.spring(duration: 0.2), value: isActive)

                Text(tab.rawValue)
                    .font(.system(size: 10.5, weight: isActive ? .semibold : .medium))
                    .foregroundStyle(isActive ? Color.budgiePrimary : Color(hex: "#A3A3A3"))
                    .tracking(0.1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(tab.rawValue)
        .accessibilityAddTraits(isActive ? [.isSelected] : [])
        .sensoryFeedback(.selection, trigger: isActive)
    }
}
