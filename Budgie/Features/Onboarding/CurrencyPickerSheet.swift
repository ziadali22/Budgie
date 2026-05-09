import SwiftUI

struct CurrencyOption: Identifiable {
    let code: String
    let name: String
    var id: String { code }
}

struct CurrencyPickerSheet: View {
    @Binding var currency: String
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""

    private static let all: [CurrencyOption] = Locale.commonISOCurrencyCodes
        .map { code in
            CurrencyOption(
                code: code,
                name: Locale.current.localizedString(forCurrencyCode: code) ?? code
            )
        }
        .sorted { $0.name < $1.name }

    private var filtered: [CurrencyOption] {
        guard !searchText.isEmpty else { return Self.all }
        return Self.all.filter {
            $0.code.localizedCaseInsensitiveContains(searchText) ||
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List(filtered) { item in
                Button {
                    HapticFeedbackManager.shared.selection()
                    currency = item.code
                    dismiss()
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.code)
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(Color.budgiePrimary)
                            Text(item.name)
                                .font(.system(size: 13))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        if currency == item.code {
                            Image(systemName: "checkmark")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(Color.budgiePrimary)
                        }
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            .listStyle(.plain)
            .searchable(text: $searchText, prompt: "Search currency")
            .navigationTitle("Select Currency")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
