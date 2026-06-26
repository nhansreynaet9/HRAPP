import SwiftUI

struct StatsGrid: View {
    let presentCount: Int
    let absentCount: Int
    let lateCount: Int
    let totalRate: String

    var body: some View {
        LazyVGrid(
            columns: [
                GridItem(.flexible(), spacing: 14),
                GridItem(.flexible(), spacing: 14)
            ],
            spacing: 14
        ) {
            SummaryTile(title: "Present",  value: "\(presentCount)", icon: "checkmark.circle.fill", color: .brandGreen)
            SummaryTile(title: "Absent",   value: "\(absentCount)",  icon: "xmark.circle.fill",    color: .brandRed)
            SummaryTile(title: "Late",     value: "\(lateCount)",    icon: "clock.fill",            color: .orange)
            SummaryTile(title: "Rate",     value: totalRate,         icon: "chart.bar.fill",        color: .purple)
        }
    }
}
