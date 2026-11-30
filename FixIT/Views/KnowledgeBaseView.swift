import SwiftUI

struct KnowledgeBaseView: View {
    @State private var searchText = ""
    private let service = KnowledgeBaseService()

    private var entries: [TroubleshootingEntry] {
        service.search(query: searchText)
    }

    var body: some View {
        NavigationStack {
            List {
                if entries.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                } else {
                    Section {
                        ForEach(entries) { entry in
                            NavigationLink(destination: KnowledgeEntryDetailView(entry: entry)) {
                                EntryRow(entry: entry)
                                    .padding(.vertical, 4)
                            }
                        }
                    } header: {
                        Text("(entries.count) Einträge")
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(FixITDesign.background)
            .navigationTitle("Wissensdatenbank")
            .searchable(text: $searchText, prompt: "Fehler oder Stichwort")
        }
    }
}

struct EntryRow: View {
    let entry: TroubleshootingEntry

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "wrench.and.screwdriver.fill")
                .foregroundStyle(FixITDesign.accent)
                .frame(width: 32, height: 32)
                .background(FixITDesign.accent.opacity(0.14))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text("\(entry.platform) · \(entry.category)")
                    .font(.subheadline)
                    .foregroundStyle(FixITDesign.mutedText)
            }
        }
    }
}
