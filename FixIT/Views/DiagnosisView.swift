import SwiftUI

struct DiagnosisView: View {
    @State private var query = ""
    private let service = KnowledgeBaseService()

    private var results: [TroubleshootingEntry] {
        service.search(query: query)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    DiagnosisIntro()
                    DiagnosisSearchField(query: $query)

                    if query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        DiagnosisEmptyPrompt()
                    } else if results.isEmpty {
                        DiagnosisNoResults(query: query)
                    } else {
                        DiagnosisResults(results: results)
                    }
                }
                .padding()
            }
            .background(FixITDesign.background)
            .navigationTitle("Diagnose")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

private struct DiagnosisIntro: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Was ist passiert?")
                .font(.title2.weight(.bold))

            Text("Gib eine Fehlermeldung oder Stichwörter ein. Die Suche bleibt vollständig auf deinem Gerät.")
                .font(.subheadline)
                .foregroundStyle(FixITDesign.mutedText)
        }
    }
}

private struct DiagnosisSearchField: View {
    @Binding var query: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(FixITDesign.accent)

            TextField("Fehlermeldung oder Stichwort", text: $query)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            if !query.isEmpty {
                Button("Eingabe löschen", systemImage: "xmark.circle.fill") {
                    query = ""
                }
                .labelStyle(.iconOnly)
                .foregroundStyle(FixITDesign.mutedText)
            }
        }
        .padding()
        .background(FixITDesign.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FixITDesign.cornerRadius))
    }
}

private struct DiagnosisEmptyPrompt: View {
    var body: some View {
        ContentUnavailableView(
            "Bereit für die Diagnose",
            systemImage: "waveform.path.ecg",
            description: Text("Suche zum Beispiel nach „permission denied“ oder „DNS“.")
        )
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
    }
}

private struct DiagnosisNoResults: View {
    let query: String

    var body: some View {
        ContentUnavailableView(
            "Keine Treffer",
            systemImage: "magnifyingglass",
            description: Text("Für „(query)“ wurden keine lokalen Einträge gefunden.")
        )
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
    }
}

private struct DiagnosisResults: View {
    let results: [TroubleshootingEntry]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Passende Einträge")
                .font(.headline)

            ForEach(results) { entry in
                NavigationLink(destination: KnowledgeEntryDetailView(entry: entry)) {
                    EntryRow(entry: entry)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
