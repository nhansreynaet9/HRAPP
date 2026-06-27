//
//  SummaryBanner.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//
import SwiftUI

// MARK: - Data Model
struct DailyAttendanceStat: Identifiable {
    let id = UUID()
    let day: Int
    let present: Int
    let late: Int
    let absent: Int
}

// MARK: - Banner
struct SummaryBannerView: View {
    @ObservedObject var viewModel: AdminDashboardViewModel

    private var dailyStats: [DailyAttendanceStat] {
        let cal = Calendar.current
        let today = Date()
        return (0..<30).reversed().enumerated().map { index, daysAgo in
            let date     = cal.date(byAdding: .day, value: -daysAgo, to: today)!
            let dayStart = cal.startOfDay(for: date)
            let dayEnd   = cal.date(byAdding: .day, value: 1, to: dayStart)!

            let dayRecords = viewModel.filteredSummaries.filter {
                guard let seen = $0.lastSeen else { return false }
                return seen >= dayStart && seen < dayEnd
            }

            return DailyAttendanceStat(
                day:     index + 1,
                present: dayRecords.reduce(0) { $0 + $1.presentCount },
                late:    dayRecords.reduce(0) { $0 + $1.lateCount },
                absent:  dayRecords.reduce(0) { $0 + $1.absentCount }
            )
        }
    }

    private var isEmpty: Bool {
        dailyStats.allSatisfy { $0.present == 0 && $0.late == 0 && $0.absent == 0 }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            headerRow
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 12)

            if isEmpty {
                emptyChart
            } else {
                AttendanceLineChart(stats: dailyStats)
                    .frame(height: 130)
                    .padding(.horizontal, 12)
                    .padding(.bottom, 4)

                legendRow
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
            }
        }
        .background(Color.brandGreenLight)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.brandGreen.opacity(0.12), lineWidth: 1)
        )
    }

    // MARK: - Header
    private var headerRow: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("30-Day Attendance")
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(.brandGreen)
                Text("Present · Late · Absent")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.brandGreen.opacity(0.6))
            }
            Spacer()
            HStack(spacing: 5) {
                Circle()
                    .fill(Color.brandGreen)
                    .frame(width: 6, height: 6)
                Text("Live")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.brandGreen)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Color.brandGreen.opacity(0.12))
            .clipShape(Capsule())
        }
    }

    // MARK: - Legend
    private var legendRow: some View {
        HStack(spacing: 16) {
            LegendDot(color: .brandGreen, label: "Present")
            LegendDot(color: .orange,     label: "Late")
            LegendDot(color: .brandRed,   label: "Absent")
            Spacer()
            Text("Last 30 days")
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.secondary)
        }
    }

    // MARK: - Empty
    private var emptyChart: some View {
        VStack(spacing: 8) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 28, weight: .light))
                .foregroundColor(.brandGreen.opacity(0.3))
            Text("No data for this period")
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 130)
    }
}

// MARK: - Line Chart
struct AttendanceLineChart: View {
    let stats: [DailyAttendanceStat]

    private var maxVal: CGFloat {
        let max = stats.flatMap { [$0.present, $0.late, $0.absent] }.max() ?? 1
        return CGFloat(max == 0 ? 1 : max)
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack {
                // Grid lines
                VStack(spacing: 0) {
                    ForEach(0..<4) { _ in
                        Divider().opacity(0.08)
                        Spacer()
                    }
                    Divider().opacity(0.08)
                }

                // Area fills
                areaPath(keyPath: \.present, color: .brandGreen, width: w, height: h)
                areaPath(keyPath: \.late,    color: .orange,     width: w, height: h)
                areaPath(keyPath: \.absent,  color: .brandRed,   width: w, height: h)

                // Lines
                linePath(keyPath: \.present, color: .brandGreen, width: w, height: h)
                linePath(keyPath: \.late,    color: .orange,     width: w, height: h)
                linePath(keyPath: \.absent,  color: .brandRed,   width: w, height: h)

                // End dots
                lastDot(keyPath: \.present, color: .brandGreen, width: w, height: h)
                lastDot(keyPath: \.late,    color: .orange,     width: w, height: h)
                lastDot(keyPath: \.absent,  color: .brandRed,   width: w, height: h)
            }
        }
    }

    // MARK: Area
    private func areaPath(keyPath: KeyPath<DailyAttendanceStat, Int>, color: Color, width: CGFloat, height: CGFloat) -> some View {
        let points = chartPoints(keyPath: keyPath, width: width, height: height)
        guard points.count > 1 else { return AnyView(EmptyView()) }
        var path = Path()
        path.move(to: CGPoint(x: points[0].x, y: height))
        for point in points { path.addLine(to: point) }
        path.addLine(to: CGPoint(x: points.last!.x, y: height))
        path.closeSubpath()
        return AnyView(path.fill(color.opacity(0.06)))
    }

    // MARK: Line
    private func linePath(keyPath: KeyPath<DailyAttendanceStat, Int>, color: Color, width: CGFloat, height: CGFloat) -> some View {
        let points = chartPoints(keyPath: keyPath, width: width, height: height)
        guard points.count > 1 else { return AnyView(EmptyView()) }
        var path = Path()
        path.move(to: points[0])
        for point in points.dropFirst() { path.addLine(to: point) }
        return AnyView(
            path.stroke(color, style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
        )
    }

    // MARK: Last dot
    private func lastDot(keyPath: KeyPath<DailyAttendanceStat, Int>, color: Color, width: CGFloat, height: CGFloat) -> some View {
        let points = chartPoints(keyPath: keyPath, width: width, height: height)
        guard let last = points.last else { return AnyView(EmptyView()) }
        return AnyView(
            ZStack {
                Circle().fill(color.opacity(0.25)).frame(width: 10, height: 10)
                Circle().fill(color).frame(width: 5, height: 5)
            }
            .position(last)
        )
    }

    // MARK: Points
    private func chartPoints(keyPath: KeyPath<DailyAttendanceStat, Int>, width: CGFloat, height: CGFloat) -> [CGPoint] {
        guard stats.count > 1 else { return [] }
        let count = stats.count
        return stats.enumerated().map { i, stat in
            let x = width * CGFloat(i) / CGFloat(count - 1)
            let y = height - (CGFloat(stat[keyPath: keyPath]) / maxVal) * height * 0.85
            return CGPoint(x: x, y: y)
        }
    }
}

// MARK: - Legend Dot
private struct LegendDot: View {
    let color: Color
    let label: String

    var body: some View {
        HStack(spacing: 5) {
            Circle()
                .fill(color)
                .frame(width: 7, height: 7)
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.secondary)
        }
    }
}
