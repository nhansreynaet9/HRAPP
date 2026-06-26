//
//  AttendanceStatsServices.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//

import Foundation

final class AttendanceStatsService {

    static let shared = AttendanceStatsService()

    private init() {}

    func fetchStats() async throws -> [UserAttendanceStat] {
        let response = try await APIManager.shared.request(
            AttendanceStatsResponse.self,
            endpoint : .attendanceStats,
            method: .GET
        )

        return response.stats
    }
}
