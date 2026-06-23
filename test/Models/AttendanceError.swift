enum AttendanceError: LocalizedError {
    case unauthenticated
    case invalidURL

    var errorDescription: String? {
        switch self {
        case .unauthenticated: return "User is not logged in."
        case .invalidURL:      return "The request URL is invalid."
        }
    }
}