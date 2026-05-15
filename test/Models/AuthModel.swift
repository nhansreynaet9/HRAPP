//
//  AuthModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 13/5/26.
//

import Foundation

struct AuthResponse: Codable {
    let success: Bool
    let accessToken: String?
    let message: String?
    let user: UserData?
    
    struct UserData: Codable {
        let id: String
        let username: String
        let email: String
        let role: String
        let avatar: String?
        let createdAt: String?
    }
}
