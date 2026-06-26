import Foundation

struct AllUsersResponse: Codable {
    let success: Bool
    let users: [User]
}

struct User: Codable, Identifiable {
    let id: String
    let username: String
    let email: String
    let avatar: String?
    let role: String
    let uuid: String
    let createdAt: String
    let updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case username
        case email
        case avatar
        case role
        case uuid
        case createdAt
        case updatedAt
    }
}
