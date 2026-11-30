import SwiftUI

struct KnowledgeEntryDetailView: View {
    let entry: TroubleshootingEntry

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                EntryDetailHeader(entry: entry)
                EntryDetailSection(title: "Problem", icon: "exclamationmark.triangle", color: FixITDesign.warning) {
                    Text(entry.errorMessage)
                        .font(.body.monospaced())
                        .foregroundStyle(.primary)
                }
                EntryDetailSection(title: "Mögliche Ursache", icon: "questionmark.circle", color: FixITDesign.accent) {
                    Text(entry.cause)
                }
                EntryDetailSection(title: "Diagnose", icon: "stethoscope", color: FixITDesign.accent) {
                    Text(entry.diagnosis)
                }
                EntryDetailSection(title: "Lösung", icon: "checkmark.circle", color: FixITDesign.success) {
                    Text(entry.solution)
                }

                if !entry.commands.isEmpty {
                    EntryCommandsSection(commands: entry.commands)
                }
            }
            .padding()
        }
        .background(FixITDesign.background)
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct EntryDetailHeader: View {
    let entry: TroubleshootingEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(entry.title)
                .font(.title2.weight(.bold))

            HStack {
                Label(entry.platform, systemImage: "desktopcomputer")
                Label(entry.category, systemImage: "tag")
            }
            .font(.subheadline)
            .foregroundStyle(FixITDesign.mutedText)
        }
    }
}

private struct EntryDetailSection<Content: View>: View {
    let title: String
    let icon: String
    let color: Color
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(title, systemImage: icon)
                .font(.headline)
                .foregroundStyle(color)

            content
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixITCard()
    }
}

private struct EntryCommandsSection: View {
    let commands: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("Beispielbefehle", systemImage: "terminal")
                .font(.headline)
                .foregroundStyle(FixITDesign.accent)

            ForEach(commands, id: \.self) { command in
                Text(command)
                    .font(.body.monospaced())
                    .foregroundStyle(FixITDesign.success)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 3)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixITCard()
    }
}
