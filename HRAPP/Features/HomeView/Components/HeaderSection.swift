import SwiftUI

struct HeaderSection: View {
    var body: some View {
        VStack(spacing: 8) {
            // Main Clock Readout
            Text(
                Date().formatted(
                    date: .omitted,
                    time: .shortened
                )
            )
            .font(
                .system(
                    size: 46,
                    weight: .black,
                    design: .rounded
                )
            )
            .foregroundColor(.tealPrimary)
            
            // Subtitle Date Badge
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.secondary)
                
                Text(
                    Date().formatted(
                        date: .complete,
                        time: .omitted
                    )
                )
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .textCase(.uppercase)
                .tracking(1.2)
                .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.tealPrimary.opacity(0.05))
            .clipShape(Capsule())
        }
        .padding(.top, 24)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
    }
}
