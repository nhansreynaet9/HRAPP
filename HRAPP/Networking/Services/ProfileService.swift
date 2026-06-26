//
//  ProfileService.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//

import Foundation

final class ProfileService: Sendable {
    static let shared = ProfileService()
    private init() {}

    func fetchProfile() async throws -> UserProfile {
        let response = try await APIManager.shared.request(
            ProfileResponse.self,
            endpoint: .profile,
            method: .GET
        )
        return response.user
    }
}
