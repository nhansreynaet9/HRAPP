//
//  LeaveRequest.swift
//  test
//

import Foundation

// Single user struct used everywhere
struct LeaveUser: Codable {
    let username: String
    let email: String
    let role: String
}

// Single request model used by both user (LeaveViewModel) and admin (AdminLeaveRequestsViewModel)
struct LeaveRequest: Identifiable, Codable {
    let id: String
    let userId: LeaveUser?
    let leaveType: String?
    let dates: [String]
    let dateRange: String?
    let reason: String
    var status: String          // var so admin can update locally after PATCH
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, leaveType, dates, dateRange, reason, status, createdAt
    }
}

// Shared response wrappers
struct LeaveRequestsResponse: Codable {
    let success: Bool
    let requests: [LeaveRequest]
    let count: Int
}

struct PermissionsResponse: Codable {
    let success: Bool
    let requests: [LeaveRequest]
}

struct UpdateStatusResponse: Codable {
    let success: Bool
    let message: String
}
