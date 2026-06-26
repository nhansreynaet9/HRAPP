import SwiftUI

struct EmptyState: View {
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.tealPrimary.opacity(0.06))
                    .frame(width: 64, height: 64)
                
                Image(systemName: "doc.text.magnifyingglass")
                    .font(.system(size: 24, weight: .regular))
                    .foregroundColor(.tealPrimary.opacity(0.7))
            }

            Text("No records today")
                .font(.system(.callout, design: .rounded))
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
    }
}
