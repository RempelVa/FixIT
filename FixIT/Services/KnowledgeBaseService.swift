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
            .compactMap { entry in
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
                return (entry, score: matchingTokens + exactMatchBonus)
            }
            .sorted {
                if $0.score == $1.score {
                    return $0.entry.title < $1.entry.title
                }
                return $0.score > $1.score
            }
            .map(\.entry)
    }

    private func normalized(_ value: String) -> String {
        value
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            .replacingOccurrences(of: "/", with: " ")
            .split(whereSeparator: { $0.isWhitespace || $0.isPunctuation })
            .joined(separator: " ")
    }
}
