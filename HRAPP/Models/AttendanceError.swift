//
//  AttendanceError.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import Foundation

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
