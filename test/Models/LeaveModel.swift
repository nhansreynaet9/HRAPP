//
//  LeaveModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 15/5/26.
//

import Foundation


struct LeaveModel: Codable {
    let success: Bool
    let message: String
    let permission: LeavePermission
}

struct LeavePermission: Codable, Identifiable {
    let id: String
    let dates: [String]
    let reason: String
    let status: String
    let createdAt: String
    let updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case dates, reason, status, createdAt, updatedAt
    }
}
