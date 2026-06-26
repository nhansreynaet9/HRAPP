//
//  ProfileModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import Foundation

struct UserProfile: Codable {
    let id: String
    let username: String
    let email: String
    let avatar: String?
    let role: String
}

struct ProfileResponse: Codable {
    let success: Bool
    let user: UserProfile
}
