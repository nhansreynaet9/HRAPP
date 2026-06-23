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

final class AttendanceService: AttendanceServiceProtocol {


    func fetchHistory() async throws -> [AttendanceRecord] {
        let request = try makeRequest(
            endpoint: Constants.Endpoints.attendance,
            method: "GET"
        )
        let (data, _) = try await URLSession.shared.data(for: request)

        do {
            let decoded = try JSONDecoder().decode(AttendanceResponse.self, from: data)
            return decoded.records ?? []
        } catch {
            let raw = String(data: data, encoding: .utf8) ?? "nil"
            print("Parsing Error: \(error)\nRaw JSON: \(raw)")
            throw error
        }
    }


    func punch(isPunchIn: Bool) async throws {
        let endpoint = isPunchIn
            ? Constants.Endpoints.punchIn
            : Constants.Endpoints.punchOut

        let request = try makeRequest(endpoint: endpoint, method: "POST")
        _ = try await URLSession.shared.data(for: request)
    }


    private func makeRequest(endpoint: String, method: String) throws -> URLRequest {
        let token = AuthManager.shared.getToken()
        guard !token.isEmpty else {
            throw AttendanceError.unauthenticated
        }
        guard let url = URL(string: "\(Constants.API.baseURL)\(endpoint)") else {
            throw AttendanceError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json",  forHTTPHeaderField: "Accept")
        return request
    }
}
