import SwiftUI
extension Color {
    static let teal = Color(red: 0.06, green: 0.43, blue: 0.34)
    static let brandGreen      = Color(red: 0.10, green: 0.55, blue: 0.35)
    static let brandGreenLight = Color(red: 0.88, green: 0.96, blue: 0.91)
    static let brandRed        = Color(red: 0.85, green: 0.18, blue: 0.18)
}
 extension View {
   func authFieldStyle(colorScheme: ColorScheme) -> some View {
       self
           .padding(.horizontal, 16)
           .padding(.vertical, 16)
           .background(colorScheme == .dark ? Color.white.opacity(0.03) : Color(.systemBackground))
           .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
           .overlay(
               RoundedRectangle(cornerRadius: 16, style: .continuous)
                   .stroke(
                       colorScheme == .dark ? Color.white.opacity(0.08) : Color.black.opacity(0.04),
                       lineWidth: 1
                   )
           )
   }
}

extension Color {
    // Single, robust hex initializer that handles alphanumerics, hashes, and variable lengths safely
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 1)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    static let tealPrimary = Color(
        red: 0.00,
        green: 0.72,
        blue: 0.67
    )

    static let tealDark = Color(
        red: 0.00,
        green: 0.52,
        blue: 0.50
    )
    
    /// Balanced mid-tone teal-blue (#1A8294) - Great for "Pending" or processing states
    static let tealPending = Color(hex: "#1A8294")
    
    /// Sophisticated slate teal-gray (#6E858C) - Keeps "Rejected" looking neat, not muddy
    static let tealRejected = Color(hex: "#6E858C")
    

}
