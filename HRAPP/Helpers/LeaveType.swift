//
//  LeaveType.swift
//  test
//
//  Created by Sreynaet.NHAN on 21/5/26.
//

import Foundation

enum LeaveType: String, CaseIterable {
    case sick    = "Sick"
    case annual  = "Annual"
    case casual  = "Casual"
    case other   = "Other"
    
    var icon: String {
        switch self {
        case .sick:   return "thermometer.medium"
        case .annual: return "sun.max.fill"
        case .casual: return "person.fill"
        case .other:  return "ellipsis.circle.fill"
        }
    }
}
