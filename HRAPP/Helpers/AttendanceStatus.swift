//
//  AttendanceStatus.swift
//  test
//
//  Created by Sreynaet.NHAN on 19/5/26.
//

import SwiftUI

enum AttendanceStatus: String {
    case present
    case late
    case absent

    var color: Color {
        switch self {
        case .present:
            return .green

        case .late:
            return .orange

        case .absent:
            return .red
        }
    }
}
