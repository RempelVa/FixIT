import SwiftUI

struct HistoryView: View {
    private let history = SampleData.history

    var body: some View {
        NavigationStack {
            List {
                if history.isEmpty {
                    ContentUnavailableView(
                        "Noch kein Verlauf",
                        systemImage: "clock.arrow.circlepath",
                        description: Text("Deine lokalen Diagnosen werden hier angezeigt.")
                    )
                } else {
                    Section {
                        ForEach(history) { item in
                            HistoryRow(item: item)
                        }
                    } header: {
                        Text("Lokale Analysen")
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(FixITDesign.background)
            .navigationTitle("Verlauf")
        }
    }
}

private struct HistoryRow: View {
    let item: AnalysisHistoryItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.inputText)
                .font(.headline)
                .foregroundStyle(.primary)

            if let matchedEntryTitle = item.matchedEntryTitle {
                Label(matchedEntryTitle, systemImage: "checkmark.circle.fill")
                    .font(.subheadline)
                    .foregroundStyle(FixITDesign.success)
            }

            Text(item.createdAt, format: .dateTime.day().month(.abbreviated).hour().minute())
                .font(.caption)
                .foregroundStyle(FixITDesign.mutedText)
        }
        .padding(.vertical, 4)
    }
}
