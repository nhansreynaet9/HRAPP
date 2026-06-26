import Foundation
import Combine
import SwiftUI

enum Tab: Int, CaseIterable {
    case Home       = 0
    case dashboard   = 1
    case leave       = 2
    case profile     = 3

    var title: String {
        switch self {
        case .Home:        return "Home"
        case .dashboard:   return "Dashboard"
        case .leave:       return "Leave"
        case .profile:     return "Profile"
            
        }
    }

    var icon: String {
        switch self {
        case .Home:        return "house.fill"
        case .dashboard:   return "square.grid.2x2.fill"
        case .leave:       return "calendar.badge.plus"
        case .profile:     return "person.fill"
        }
    }
}

@MainActor
class TabCoordinator: ObservableObject {
    @Published var selectedTab: Tab = .Home

    func switchTab(to tab: Tab) {
        selectedTab = tab
    }
}
