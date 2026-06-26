//
//  AuthManager.swift
//  test
//
//  Created by Sreynaet.NHAN on 15/5/26.
//

import Foundation
import Security

class AuthManager {

    static let shared = AuthManager()


    private let tokenKey    = "accessToken"
    private let userIdKey   = "userId"
    private let userRoleKey = "userRole"

    func saveToken(_ token: String) {
        save(key: tokenKey, value: token)
      
    }

    func getToken() -> String {
        let token = read(key: tokenKey) ?? ""
        if token.isEmpty {
           
        }
        return token
    }


    func saveUserId(_ userId: String) {
        save(key: userIdKey, value: userId)
     
    }

    var userId: String {
        read(key: userIdKey) ?? ""
    }



    func saveRole(_ role: String) {
        save(key: userRoleKey, value: role)
    }

    func getRole() -> String {
        read(key: userRoleKey) ?? ""
    }


    var isLoggedIn: Bool {
        !getToken().isEmpty
    }

    func logout() {
        delete(key: tokenKey)
        delete(key: userIdKey)
        delete(key: userRoleKey)
        UserDefaults.standard.set(false, forKey: "hasSeenOnboarding")
        print("🔒 Logged out — Keychain entries removed.")
    }



    @discardableResult
    private func save(key: String, value: String) -> Bool {
        guard let data = value.data(using: .utf8) else { return false }


        delete(key: key)

        let query: [String: Any] = [
            kSecClass as String:           kSecClassGenericPassword,
            kSecAttrAccount as String:     key,
            kSecValueData as String:       data,
            kSecAttrAccessible as String:  kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]

        let status = SecItemAdd(query as CFDictionary, nil)
        if status != errSecSuccess {
          
        }
        return status == errSecSuccess
    }

    private func read(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String:       kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String:  true,
            kSecMatchLimit as String:  kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8)
        else { return nil }

        return value
    }

    @discardableResult
    private func delete(key: String) -> Bool {
        let query: [String: Any] = [
            kSecClass as String:       kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess || status == errSecItemNotFound
    }
}
