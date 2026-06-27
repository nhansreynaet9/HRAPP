import SwiftUI
import Combine
@MainActor
final class AdminDashboardViewModel: ObservableObject {
//    @Published var dailyStats: [DailyAttendanceStat] = []
    @Published private(set) var filteredSummaries: [UserAttendanceSummary] = []
    @Published private(set) var todaySummaries:    [UserAttendanceSummary] = []
    @Published private(set) var isLoading = false
    @Published var selectedFilter: AttendanceFilter = .today

    private var rawStats: [UserAttendanceStat] = []

    // MARK: - Filter
    enum AttendanceFilter: String, CaseIterable {
        case today = "Today"
        case week  = "This Week"
        case month = "This Month"
        case year  = "This Year"

        var dateRange: (start: Date, end: Date) {
            let cal = Calendar.current
            let now = Date()
            switch self {
            case .today:
                return (cal.startOfDay(for: now), now)
            case .week:
                let start = cal.date(from: cal.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now))!
                return (start, now)
            case .month:
                let start = cal.date(from: cal.dateComponents([.year, .month], from: now))!
                return (start, now)
            case .year:
                let start = cal.date(from: cal.dateComponents([.year], from: now))!
                return (start, now)
            }
        }
    }

    // MARK: - Computed Aggregates
    var totalPresent: Int { filteredSummaries.reduce(0) { $0 + $1.presentCount } }
    var totalLate:    Int { filteredSummaries.reduce(0) { $0 + $1.lateCount } }
    var totalAbsent:  Int { filteredSummaries.reduce(0) { $0 + $1.absentCount } }
    var totalUsers:   Int { filteredSummaries.count }

    var attendanceRate: Int {
        guard totalUsers > 0 else { return 0 }
        return Int(Double(totalPresent + totalLate) / Double(totalUsers) * 100)
    }

    var presentUsers: [UserAttendanceSummary] { filteredSummaries.filter { $0.presentCount > 0 } }
    var lateUsers:    [UserAttendanceSummary] { filteredSummaries.filter { $0.lateCount > 0 && $0.presentCount == 0 } }
    var absentUsers:  [UserAttendanceSummary] { filteredSummaries.filter { $0.presentCount == 0 && $0.lateCount == 0 } }

    var todayPresentCount: Int { todaySummaries.reduce(0) { $0 + $1.presentCount } }
    var todayLateCount:    Int { todaySummaries.reduce(0) { $0 + $1.lateCount } }
    var todayAbsentCount:  Int { todaySummaries.reduce(0) { $0 + $1.absentCount } }
    var todayCheckedIn:    Int { todayPresentCount + todayLateCount }

    // MARK: - Public API
    func load() {
        Task {
            isLoading = true
            defer { isLoading = false }
            do {
                let response = try await APIManager.shared.request(
                    AttendanceStatsResponse.self,
                    endpoint: .attendanceStats,
                    method: .GET
                )
                rawStats = response.stats
                applyFilter()
            } catch {
                print("❌ Failed to load attendance stats:", error)
            }
        }
    }

    func applyFilter() {
        filteredSummaries = buildSummaries(for: selectedFilter.dateRange)
        todaySummaries    = buildSummaries(for: AttendanceFilter.today.dateRange)
    }

    // MARK: - Private
    private func buildSummaries(for range: (start: Date, end: Date)) -> [UserAttendanceSummary] {
        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        let inRange = rawStats.filter {
            guard let date = iso.date(from: $0.createdAt) else { return false }
            return date >= range.start && date <= range.end
        }

        var grouped: [String: [UserAttendanceStat]] = [:]
        for stat in inRange { grouped[stat.userId, default: []].append(stat) }

        return grouped.map { userId, records in
            let first   = records.first!
            let lastSeen = records.compactMap { iso.date(from: $0.createdAt) }.max()
            return UserAttendanceSummary(
                id:           userId,
                username:     first.username,
                email:        first.email,
                presentCount: records.reduce(0) { $0 + $1.presentCount },
                lateCount:    records.reduce(0) { $0 + $1.lateCount },
                absentCount:  records.reduce(0) { $0 + $1.absentCount },
                lastSeen:     lastSeen
            )
        }
        .sorted { ($0.lastSeen ?? .distantPast) > ($1.lastSeen ?? .distantPast) }
    }
}
