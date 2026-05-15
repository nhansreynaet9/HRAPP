import Foundation

struct AttendanceRecord: Codable, Identifiable {
    let id: String
    let punchInTime: String?
    let punchOutTime: String?
    let status: String
    let createdAt: String?
    let date: String?
    enum CodingKeys: String, CodingKey {
      
        case id = "_id"
        case punchInTime, punchOutTime, status, createdAt, date
    }
}

struct AttendanceResponse: Codable {
    let success: Bool
    let records: [AttendanceRecord]?
    let message: String?
}
