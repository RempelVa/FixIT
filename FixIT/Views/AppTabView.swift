import SwiftUI

enum AppTab: Hashable {
    case dashboard
    case diagnosis
    case knowledgeBase
    case history
}

struct AppTabView: View {
    @State private var selectedTab: AppTab = .dashboard

    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "square.grid.2x2")
                }
                .tag(AppTab.dashboard)

            DiagnosisView()
                .tabItem {
                    Label("Diagnose", systemImage: "stethoscope")
                }
                .tag(AppTab.diagnosis)

            KnowledgeBaseView()
                .tabItem {
                    Label("Wissensdatenbank", systemImage: "books.vertical")
                }
                .tag(AppTab.knowledgeBase)

            HistoryView()
                .tabItem {
                    Label("Verlauf", systemImage: "clock.arrow.circlepath")
                }
                .tag(AppTab.history)
        }
        .tint(FixITDesign.accent)
    }
}
