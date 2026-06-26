import SwiftUI

struct ActivitySection: View {
    let records: [AttendanceRecord]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            headerView
            contentView
        }
        .padding(.horizontal, 20)
    }
}

private extension ActivitySection {

    var headerView: some View {
        HStack(alignment: .lastTextBaseline) {
            Text("My Activity")
                .font(.system(.title3, design: .rounded))
                .fontWeight(.bold)

            Spacer()

            Text("Recent logs")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 4)
    }

    var contentView: some View {
        VStack(spacing: 0) {
            if records.isEmpty {
                EmptyState()
            } else {
                ForEach(
                    Array(records.prefix(5).enumerated()),
                    id: \.element.id
                ) { index, record in

                    // FIXED: Properties now perfectly match the struct definition below
                    ActivityRowhome(
                        status: record.status,
                        dateString: (record.punchInTime ?? record.createdAt ?? "").formattedAttendanceTime(),
                        iconColor: AttendanceStatus(rawValue: record.status.lowercased())?.color ?? .gray
                    )

                    if index < records.prefix(5).count - 1 {
                        Divider()
                            .padding(.leading, 20)
                    }
                }
            }
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: .black.opacity(0.04), radius: 12, x: 0, y: 6)
    }
}

struct ActivityRowhome: View {
    let status: String
    let dateString: String
    let iconColor: Color
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 14) {
            Circle()
                .fill(iconColor)
                .frame(width: 14, height: 14)

            VStack(alignment: .leading, spacing: 4) {
                Text(status)
                    .font(.headline)

                Text(dateString)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.secondary.opacity(0.5))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(colorScheme == .dark ? Color.white.opacity(0.05) : Color.white)
        )
    }
}
