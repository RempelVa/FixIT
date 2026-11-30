import Foundation

struct TroubleshootingEntry: Identifiable, Hashable {
    let id: String
    let title: String
    let category: String
    let platform: String
    let errorMessage: String
    let keywords: [String]
    let cause: String
    let diagnosis: String
    let solution: String
    let commands: [String]
}

struct AnalysisHistoryItem: Identifiable, Hashable {
    let id: String
    let inputText: String
    let matchedEntryTitle: String?
    let createdAt: Date
}
