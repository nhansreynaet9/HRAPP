//
//  AuthService.swift
//  test
//
//  Created by Sreynaet.NHAN on 1/6/26.
//
import SwiftUI

final class AuthService: Sendable {

    static let shared = AuthService()
    private init() {}

    func login(email: String, password: String) async throws -> AuthResponse {
        try await APIManager.shared.request(
            AuthResponse.self,
            endpoint: .login,
            method: .POST,
            body: ["email": email, "password": password]
        )
    }
}

