//
//  AuthManager.swift
//  test
//
//  Created by Sreynaet.NHAN on 15/5/26.
//

import Foundation

class AuthManager {
    static let shared = AuthManager()
    private let tokenKey = "accessToken"

    // Call this in your Login Screen after successful login
    func saveToken(_ token: String) {
        UserDefaults.standard.set(token, forKey: tokenKey)
        print("✅ Token saved to storage: \(token.prefix(10))...")
    }


    func getToken() -> String {
        let token = UserDefaults.standard.string(forKey: tokenKey) ?? ""
        if token.isEmpty {
            print("⚠️ AuthManager: No token found in storage.")
        }
        return token
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: tokenKey)
    }
}
