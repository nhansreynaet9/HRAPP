import SwiftUI

struct AdminUserAttendanceRow: View {
    let summary: UserAttendanceSummary

    private var dominantColor: Color {
        if summary.presentCount >= summary.lateCount && summary.presentCount >= summary.absentCount {
            return .brandGreen
        } else if summary.lateCount >= summary.absentCount {
            return .orange
        } else {
            return .brandRed
        }
    }

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(dominantColor.opacity(0.15))
                    .frame(width: 44, height: 44)
                Text(summary.username.prefix(1).uppercased())
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundColor(dominantColor)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(summary.username)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.primary)
                    .lineLimit(1)
                Text(summary.email)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 4)

            HStack(spacing: 5) {
                AttendancePill(count: summary.presentCount, color: .brandGreen, icon: "checkmark")
                AttendancePill(count: summary.lateCount,    color: .orange,     icon: "clock")
                AttendancePill(count: summary.absentCount,  color: .brandRed,   icon: "xmark")
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
    }
}
