//
//  AttendanceService.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import Foundation

protocol AttendanceServiceProtocol {
    func fetchHistory() async throws -> [AttendanceRecord]
    func punch(isPunchIn: Bool) async throws
}

class AttendanceService: AttendanceServiceProtocol {
    static let shared = AttendanceService()
    private let api = APIManager.shared

    func fetchHistory() async throws -> [AttendanceRecord] {
        let response = try await api.request(
            AttendanceResponse.self,
            endpoint: .attendance,
            method: .GET
        )
        return response.records
    }

    func punch(isPunchIn: Bool) async throws {
        let _: EmptyResponse = try await api.request(
            EmptyResponse.self,
            endpoint: isPunchIn ? .punchIn : .punchOut,
            method: .POST
        )
    }
}
