import SwiftUI
struct SummaryTile: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(color.gradient)
                .font(.title3)
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .cornerRadius(24)
        .shadow(color: .black.opacity(0.02), radius: 10, x: 0, y: 5)
    }
}

// MARK: - Small Metric Tile (Bento Box)
struct SmallMetricTile: View {
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(label)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .cornerRadius(20)
    }
}

// MARK: - Activity Row (Recent Punches)
struct ActivityRow: View {
    let name: String
    let time: String
    let status: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 15) {
            // Initial Circle
            Circle()
                .fill(color.opacity(0.1))
                .frame(width: 42, height: 42)
                .overlay(
                    Text(name.prefix(1))
                        .foregroundColor(color)
                        .fontWeight(.bold)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.system(size: 16, weight: .semibold))
                Text(time)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Status Capsule
            Text(status.capitalized) // Automatically turns "PRESENT" to "Present"
                .font(.system(size: 11, weight: .bold))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(color.opacity(0.12))
                .foregroundColor(color)
                .clipShape(Capsule())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}
struct PunchButton: View {
    let title: String
    let icon: String
    let color: Color
    let isLoading: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                if isLoading {
                    ProgressView().tint(.white)
                } else {
                    Image(systemName: icon).font(.title)
                }
                Text(title).fontWeight(.bold)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 120)
            .background(color.gradient)
            .cornerRadius(24)
            .shadow(color: color.opacity(0.3), radius: 10, x: 0, y: 5)
        }
        .disabled(isLoading)
    }
}

