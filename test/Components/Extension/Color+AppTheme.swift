import SwiftUI

extension Color {

    static let emeraldGreen = Color(
        red: 0.05,
        green: 0.70,
        blue: 0.45
    )

    static let mintBright = Color(
        red: 0.20,
        green: 0.85,
        blue: 0.55
    )

    static let sunsetOrange = Color(
        red: 0.95,
        green: 0.35,
        blue: 0.15
    )

    static let coralBright = Color(
        red: 1.00,
        green: 0.50,
        blue: 0.30
    )

    static var punchInGradient: LinearGradient {

        LinearGradient(
            colors: [
                emeraldGreen,
                mintBright
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static var punchOutGradient: LinearGradient {

        LinearGradient(
            colors: [
                sunsetOrange,
                coralBright
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
