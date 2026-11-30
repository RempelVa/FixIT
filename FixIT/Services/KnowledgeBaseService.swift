import Foundation

struct KnowledgeBaseService {
    let entries: [TroubleshootingEntry]

    init(entries: [TroubleshootingEntry] = SampleData.entries) {
        self.entries = entries
    }

    func search(query: String) -> [TroubleshootingEntry] {
        let normalizedQuery = normalized(query)

        guard !normalizedQuery.isEmpty else {
            return entries
        }

        let queryTokens = Set(normalizedQuery.split(separator: " ").map(String.init))

        return entries
            .compactMap { entry -> ScoredEntry? in
                let searchableText = normalized([
                    entry.title,
                    entry.category,
                    entry.platform,
                    entry.errorMessage,
                    entry.keywords.joined(separator: " ")
                ].joined(separator: " "))

                let matchingTokens = queryTokens.filter { searchableText.contains($0) }.count
                guard matchingTokens > 0 else {
                    return nil
                }

                let exactMatchBonus = searchableText.contains(normalizedQuery) ? 3 : 0
                return ScoredEntry(entry: entry, score: matchingTokens + exactMatchBonus)
            }
            .sorted { (left: ScoredEntry, right: ScoredEntry) in
                if left.score == right.score {
                    return left.entry.title < right.entry.title
                }
                return left.score > right.score
            }
            .map { $0.entry }
    }

    private struct ScoredEntry {
        let entry: TroubleshootingEntry
        let score: Int
    }

    private func normalized(_ value: String) -> String {
        value
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            .replacingOccurrences(of: "/", with: " ")
            .split(whereSeparator: { $0.isWhitespace || $0.isPunctuation })
            .joined(separator: " ")
    }
}
