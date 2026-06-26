//import SwiftUI
//import Combine
//@MainActor
//final class AttendanceStatsUserViewModel: ObservableObject {
//
//    // Raw from API
//    @Published private var rawStats: [UserAttendanceStat] = []
//
//    // Derived after filter
//    @Published var filteredSummaries: [UserAttendanceSummary] = []
//    @Published var todaySummaries:    [UserAttendanceSummary] = []
//
//    @Published var isLoading = false
//    @Published var selectedFilter: AttendanceFilter = .today
//
//    enum AttendanceFilter: String, CaseIterable {
//        case today = "Today"
//        case week  = "This Week"
//        case month = "This Month"
//        case year  = "This Year"
//
//        var dateRange: (start: Date, end: Date) {
//            let cal = Calendar.current
//            let now = Date()
//            switch self {
//            case .today:
//                return (cal.startOfDay(for: now), now)
//            case .week:
//                let start = cal.date(from: cal.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now))!
//                return (start, now)
//            case .month:
//                let start = cal.date(from: cal.dateComponents([.year, .month], from: now))!
//                return (start, now)
//            case .year:
//                let start = cal.date(from: cal.dateComponents([.year], from: now))!
//                return (start, now)
//            }
//        }
//    }
//
//    // MARK: - Aggregates from filtered summaries
//    var totalPresent: Int { filteredSummaries.reduce(0) { $0 + $1.presentCount } }
//    var totalLate:    Int { filteredSummaries.reduce(0) { $0 + $1.lateCount } }
//    var totalAbsent:  Int { filteredSummaries.reduce(0) { $0 + $1.absentCount } }
//    var totalUsers:   Int { filteredSummaries.count }
//
//    var attendanceRate: Int {
//        let attended = totalPresent + totalLate
//        return totalUsers > 0 ? Int(Double(attended) / Double(totalUsers) * 100) : 0
//    }
//
//    var presentUsers: [UserAttendanceSummary] { filteredSummaries.filter { $0.presentCount > 0 } }
//    var lateUsers:    [UserAttendanceSummary] { filteredSummaries.filter { $0.lateCount > 0 && $0.presentCount == 0 } }
//    var absentUsers:  [UserAttendanceSummary] { filteredSummaries.filter { $0.presentCount == 0 && $0.lateCount == 0 } }
//
//    // MARK: - Today aggregates
//    var todayPresentCount: Int { todaySummaries.reduce(0) { $0 + $1.presentCount } }
//    var todayLateCount:    Int { todaySummaries.reduce(0) { $0 + $1.lateCount } }
//    var todayAbsentCount:  Int { todaySummaries.reduce(0) { $0 + $1.absentCount } }
//
//    // MARK: - Load
//    func load() {
//        Task {
//            isLoading = true
//            do {
//                let response = try await APIManager.shared.request(
//                    AttendanceStatsResponse.self,
//                    endpoint: .attendanceStats,
//                    method: .GET
//                )
//                rawStats = response.stats
//                applyFilter()
//            } catch {
//                print("❌ Failed to load attendance stats:", error)
//            }
//            isLoading = false
//        }
//    }
//
//    func applyFilter() {
//        let todayRange = AttendanceFilter.today.dateRange
//        filteredSummaries = groupAndFilter(range: selectedFilter.dateRange)
//        todaySummaries    = groupAndFilter(range: todayRange)
//    }
//
//    // MARK: - Client-side grouping + filtering by createdAt
//    private func groupAndFilter(range: (start: Date, end: Date)) -> [UserAttendanceSummary] {
//        let iso = ISO8601DateFormatter()
//        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
//
//        // Filter records whose createdAt falls in range
//        let inRange = rawStats.filter { stat in
//            guard let date = iso.date(from: stat.createdAt) else { return false }
//            return date >= range.start && date <= range.end
//        }
//
//        // Group by userId
//        var grouped: [String: [UserAttendanceStat]] = [:]
//        for stat in inRange {
//            grouped[stat.userId, default: []].append(stat)
//        }
//
//        // Build summaries
//        return grouped.map { (userId, records) in
//            let first = records.first!
//            let present = records.reduce(0) { $0 + $1.presentCount }
//            let late    = records.reduce(0) { $0 + $1.lateCount }
//            let absent  = records.reduce(0) { $0 + $1.absentCount }
//            let lastSeen = records.compactMap { iso.date(from: $0.createdAt) }.max()
//
//            return UserAttendanceSummary(
//                id: userId,
//                username: first.username,
//                email: first.email,
//                presentCount: present,
//                lateCount: late,
//                absentCount: absent,
//                lastSeen: lastSeen
//            )
//        }
//        .sorted { ($0.lastSeen ?? .distantPast) > ($1.lastSeen ?? .distantPast) }
//    }
//}
