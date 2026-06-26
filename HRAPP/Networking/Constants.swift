import Foundation

enum Constants {
    enum API {
        static let baseURL = "http://192.168.34.72:1999/api/"
    }
}

enum Endpoints {
    case profile
    case attendance
    case login
    case punchIn
    case punchOut
    case permissions
    case aiAssistant
    case allusers
    case permissionStatus(id: String)
    case attendanceStats

    var rawValue: String {
        switch self {
        case .attendanceStats:          return "admin/attendance-stats"
        case .allusers:                 return "admin/users"
        case .profile:                  return "profile"
        case .attendance:               return "attendance"
        case .login:                    return "auth/login"
        case .punchIn:                  return "punch-in"
        case .punchOut:                 return "punch-out"
        case .permissions:              return "permissions"
        case .aiAssistant:              return "assistant"
        case .permissionStatus(let id): return "permissions/\(id)/status"
        }
    }
}
