//
//  AdminPermissonServices .swift
//  test
//
//  Created by Sreynaet.NHAN on 5/6/26.
//

import Foundation

class PermissionService {
    static let shared = PermissionService()
   func fetchRequests() async throws -> [LeaveRequest] {
        let response = try await APIManager.shared.request(
            PermissionsResponse.self,
            endpoint: .permissions,
            method: .GET
        )
        return response.requests
    }


    func updateStatus(id: String, status: String) async throws {
        let _: EmptyResponse = try await APIManager.shared.request(
            EmptyResponse.self,
            endpoint: .permissionStatus(id: id),
            method: .PATCH,
            body: ["status": status]
        )
    }
}
