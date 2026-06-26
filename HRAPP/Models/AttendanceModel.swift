//
//  AttendanceModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import Foundation

struct AttendanceResponse: Codable {
    let success: Bool
    let records: [AttendanceRecord]
}

struct AttendanceRecord: Codable, Identifiable {
    let id: String
    let user: String
    let punchInTime: String
    let punchOutTime: String?
    let status: String
    let createdAt: String
    let updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id          = "_id"  
        case user
        case punchInTime
        case punchOutTime
        case status
        case createdAt
        case updatedAt
    }
}
