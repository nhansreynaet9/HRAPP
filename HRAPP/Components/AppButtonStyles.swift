//
//  AppButtonStyles.swift
//  test
//
//  Created by Sreynaet.NHAN on 19/5/26.


import SwiftUI

enum AppButtonStyles {

    case punchIn
    case punchOut

    case primary(label: String, icon: String? = nil)
    case secondary(label: String, icon: String? = nil)
    case destructive(label: String, icon: String? = nil)
    case ghost(label: String, icon: String? = nil)

    var label: String {

        switch self {

        case .punchIn:
            return "Punch In"

        case .punchOut:
            return "Punch Out"

        case .primary(let label, _):
            return label

        case .secondary(let label, _):
            return label

        case .destructive(let label, _):
            return label

        case .ghost(let label, _):
            return label
        }
    }

    var icon: String? {

        switch self {

        case .punchIn:
            return "arrow.right.to.line.compact"

        case .punchOut:
            return "arrow.left.to.line.compact"

        case .primary(_, let icon):
            return icon

        case .secondary(_, let icon):
            return icon

        case .destructive(_, let icon):
            return icon

        case .ghost(_, let icon):
            return icon
        }
    }

    var color: Color {

        switch self {

        case .punchIn:
            return .emeraldGreen

        case .punchOut:
            return .sunsetOrange

        case .primary:
            return .blue

        case .destructive:
            return .red

        case .secondary:
            return Color(.secondarySystemGroupedBackground)

        case .ghost:
            return .accentColor
        }
    }

    var foregroundColor: Color {

        switch self {

        case .secondary:
            return .primary

        case .ghost:
            return .accentColor

        default:
            return .white
        }
    }

    var isPunchAction: Bool {

        if case .punchIn = self {
            return true
        }

        if case .punchOut = self {
            return true
        }

        return false
    }
}
