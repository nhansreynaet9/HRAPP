import SwiftUI

struct RecentActivitySection: View {
    let records: [AttendanceRecord]
    let formatDate: (AttendanceRecord) -> String
    let statusColor: (String) -> Color
    var onViewAllPressed: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Recent Activity")
                    .font(.system(size: 17, weight: .bold))
                Spacer()
                Button("View All", action: onViewAllPressed)
                    .font(.subheadline.bold())
                    .foregroundColor(.brandGreen)
            }

            VStack(spacing: 10) {
                ForEach(records.prefix(4), id: \.id) { record in
                    ActivityRow(
                        status: record.status,
                        dateString: formatDate(record),
                        iconColor: statusColor(record.status)
                    )
                }
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(.ultraThinMaterial)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.brandGreen.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 12, x: 0, y: 6)
    }
}

struct ActivityRow: View {
    let status: String
    let dateString: String
    let iconColor: Color
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(iconColor.opacity(0.12))
                    .frame(width: 38, height: 38)
                Circle()
                    .fill(iconColor)
                    .frame(width: 10, height: 10)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(status)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.primary)
                Text(dateString)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.secondary.opacity(0.4))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(colorScheme == .dark ? Color.white.opacity(0.04) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.brandGreen.opacity(0.08), lineWidth: 1)
        )
    }
}
