//
//  PermissionHelpers.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//
import Foundation

extension LeaveRequest {
    func toDictionary() -> [String: Any]? {
        guard let data = try? JSONEncoder().encode(self),
              let dict = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return nil
        }
        return dict
    }
}
