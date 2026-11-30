import SwiftUI

enum FixITDesign {
    static let background = Color(red: 0.035, green: 0.047, blue: 0.075)
    static let cardBackground = Color(red: 0.075, green: 0.094, blue: 0.137)
    static let secondaryCardBackground = Color(red: 0.105, green: 0.129, blue: 0.180)
    static let accent = Color(red: 0.235, green: 0.565, blue: 1.000)
    static let success = Color(red: 0.290, green: 0.820, blue: 0.510)
    static let warning = Color(red: 1.000, green: 0.620, blue: 0.255)
    static let mutedText = Color.white.opacity(0.62)
    static let cornerRadius: CGFloat = 16
}

struct FixITCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(FixITDesign.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FixITDesign.cornerRadius))
    }
}

extension View {
    func fixITCard() -> some View {
        modifier(FixITCardModifier())
    }
}
