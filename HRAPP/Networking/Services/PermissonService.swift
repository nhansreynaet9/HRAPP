import Foundation



class LeaveService {
    static let shared = LeaveService()
    private let api = APIManager.shared
    func submitLeave(_ request: LeaveRequest) async throws {
        guard let body = request.toDictionary() else {
            throw NetworkError.invalidURL
        }
        let _: EmptyResponse = try await api.request(
            EmptyResponse.self,
            endpoint: .permissions,
            method: .POST,
            body: body
        )
    }

    func fetchLeaves() async throws -> [LeaveRequest] {
        let response = try await api.request(
            PermissionsResponse.self,
            endpoint: .permissions,
            method: .GET
        )
        return response.requests
    }
}
