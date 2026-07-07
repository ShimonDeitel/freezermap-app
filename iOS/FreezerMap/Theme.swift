import SwiftUI

/// icy cold blues with a frost-white accent
enum Theme {
    static let primary = Color(red: 0.118, green: 0.373, blue: 0.549)
    static let accent = Color(red: 0.749, green: 0.914, blue: 1.000)
    static let background = Color(.systemBackground)
    static let cardBackground = Color(.secondarySystemBackground)
    static let titleFont = Font.system(.largeTitle, design: .rounded).weight(.bold)
    static let headingFont = Font.system(.headline, design: .rounded).weight(.semibold)
    static let bodyFont = Font.system(.body, design: .rounded)
}
