import SwiftUI
import Charts

struct AttendanceChartSection: View {
    let records: [AttendanceRecord]
    let formatDate: (AttendanceRecord) -> String
    let statusColor: (String) -> Color

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Attendance Analytics")
                        .font(.system(size: 17, weight: .bold))
                    Text("Weekly performance overview")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.brandGreen.opacity(0.1))
                        .frame(width: 40, height: 40)
                    Image(systemName: "waveform.path.ecg")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.brandGreen)
                }
            }

            Chart {
                ForEach(records) { record in
                    BarMark(
                        x: .value("Day", formatDate(record)),
                        y: .value("Score", score(for: record.status))
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [statusColor(record.status), statusColor(record.status).opacity(0.4)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .cornerRadius(8)
                    .annotation(position: .top) {
                        Text("\(score(for: record.status))")
                            .font(.caption2.bold())
                            .foregroundColor(.secondary)
                    }
                }
            }
            .frame(height: 220)
            .chartYAxis { AxisMarks(position: .leading) }
            .chartYScale(domain: 0...100)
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

    private func score(for status: String) -> Int {
        switch status {
        case "Present": return 100
        case "Late":    return 60
        default:        return 20
        }
    }
}
