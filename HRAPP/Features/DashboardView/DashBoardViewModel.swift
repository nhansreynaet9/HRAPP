//
//  DashBoardViewModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import SwiftUI
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {

    @Published private(set) var stats: AttendanceStats = .empty
    @Published private(set) var recentRecords: [AttendanceRecord] = []
    @Published private(set) var isLoading: Bool = false

    private let attendanceVM: AttendanceViewModel

    init(attendanceVM: AttendanceViewModel) {
        self.attendanceVM = attendanceVM
    }

    static func make() -> DashboardViewModel {
        DashboardViewModel(attendanceVM: AttendanceViewModel())
    }

    func load() {
        isLoading = true
        attendanceVM.load() // ✅ was fetchHistory()

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.update(from: self.attendanceVM.records)
            self.isLoading = false
        }
    }

    func refresh() {
        load()
    }

    func statusColor(for status: String) -> Color {
        switch status.lowercased() {
        case "present": return .green
        case "late":    return .orange
        case "absent":  return .red
        default:        return .gray
        }
    }

    func formattedDate(for record: AttendanceRecord) -> String {
        let rawDate = record.punchInTime
        guard !rawDate.isEmpty else { return "N/A" }

        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter.date(from: rawDate)?
            .formatted(date: .abbreviated, time: .shortened) ?? rawDate
    }

    // MARK: - Private Helpers
    private func update(from records: [AttendanceRecord]) {
        recentRecords = Array(records.prefix(10))
        stats = makeStats(from: records)
    }

    private func makeStats(from records: [AttendanceRecord]) -> AttendanceStats {
        let present = records.filter { $0.status.lowercased() == "present" }.count
        let absent  = records.filter { $0.status.lowercased() == "absent"  }.count
        let late    = records.filter { $0.status.lowercased() == "late"    }.count
        let total   = records.count
        let pct     = total > 0 ? Int(round(Double(present) / Double(total) * 100)) : 0
        return AttendanceStats(present: present, absent: absent, late: late, rate: "\(pct)%")
    }
}

// MARK: - AttendanceStats Default
private extension AttendanceStats {
    static let empty = AttendanceStats(present: 0, absent: 0, late: 0, rate: "0%")
}
