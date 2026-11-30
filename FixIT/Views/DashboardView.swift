import SwiftUI

struct DashboardView: View {
    private let entriesCount = SampleData.entries.count

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    DashboardHeader()
                    DashboardOverviewCard(entriesCount: entriesCount)
                    DashboardQuickActions()
                    DashboardFocusCard()
                }
                .padding()
            }
            .background(FixITDesign.background)
            .navigationTitle("FixIT")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

private struct DashboardHeader: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("AI Troubleshooter")
                .font(.title3.weight(.semibold))
                .foregroundStyle(FixITDesign.accent)

            Text("Finde die Ursache. Löse das Problem.")
                .font(.title2.weight(.bold))
                .foregroundStyle(.primary)

            Text("Offline bereit für deine nächste Diagnose.")
                .font(.subheadline)
                .foregroundStyle(FixITDesign.mutedText)
        }
    }
}

private struct DashboardOverviewCard: View {
    let entriesCount: Int

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "checkmark.shield.fill")
                .font(.title)
                .foregroundStyle(FixITDesign.success)
                .frame(width: 48, height: 48)
                .background(FixITDesign.success.opacity(0.14))
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text("(entriesCount) lokale Fehlerlösungen")
                    .font(.headline)

                Text("Deine Wissensdatenbank ist offline verfügbar.")
                    .font(.subheadline)
                    .foregroundStyle(FixITDesign.mutedText)
            }

            Spacer()
        }
        .fixITCard()
    }
}

private struct DashboardQuickActions: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Schnellzugriff")
                .font(.headline)

            NavigationLink(destination: DiagnosisView()) {
                Label("Neue Diagnose starten", systemImage: "waveform.path.ecg")
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.borderedProminent)
            .tint(FixITDesign.accent)

            NavigationLink(destination: KnowledgeBaseView()) {
                Label("Wissensdatenbank öffnen", systemImage: "books.vertical")
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.bordered)
            .tint(FixITDesign.accent)
        }
    }
}

private struct DashboardFocusCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("Sicher diagnostizieren", systemImage: "lightbulb.fill")
                .font(.headline)
                .foregroundStyle(FixITDesign.warning)

            Text("FixIT zeigt nachvollziehbare Hinweise. Prüfe jeden Lösungsvorschlag, bevor du Änderungen an einem System vornimmst.")
                .font(.subheadline)
                .foregroundStyle(FixITDesign.mutedText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixITCard()
    }
}
