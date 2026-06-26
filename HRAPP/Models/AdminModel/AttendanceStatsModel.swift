import Foundation

struct AttendanceStatsResponse: Codable {
    let success: Bool
    let stats: [UserAttendanceStat]
}

struct UserAttendanceStat: Codable, Identifiable {
    let id: String
    let username: String
    let email: String
    let role: String
    let createdAt: String
    let presentCount: Int
    let lateCount: Int
    let absentCount: Int
    let userId: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case username, email, role, createdAt
        case presentCount, lateCount, absentCount, userId
    }
}

struct UserAttendanceSummary: Identifiable {
    let id: String
    let username: String
    let email: String
    let presentCount: Int
    let lateCount: Int
    let absentCount: Int
    let lastSeen: Date?
}
