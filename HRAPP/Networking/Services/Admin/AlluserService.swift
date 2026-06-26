import Foundation

final class AllUserService {

    static let shared = AllUserService()

    private init() {}

    func fetchUsers() async throws -> [User] {
        let response = try await APIManager.shared.request(
            AllUsersResponse.self,
            endpoint: .allusers,
            method: .GET
        )

        return response.users
    }
}
