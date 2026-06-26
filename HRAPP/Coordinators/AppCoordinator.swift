//
//  AppCoordinator.swift
//  test
//

import Foundation
import SwiftUI
import Combine


enum AppRoute: String, CaseIterable {
    case login = "login"
    case main  = "main"
    case admin = "admin"
    case leave = "leave"
    case attendancehistory = "attendancehistory"
    
}

extension AppRoute {
    
    static let key = "app_route"
    
    // Save
    func save() {
        UserDefaults.standard.set(self.rawValue, forKey: AppRoute.key)
    }
    
    // Load
    static func load() -> AppRoute {
        guard let raw = UserDefaults.standard.string(forKey: AppRoute.key),
              let route = AppRoute(rawValue: raw) else {
            return .login // default
        }
        return route
    }
    
    // Clear
    static func clear() {
        UserDefaults.standard.removeObject(forKey: AppRoute.key)
    }
}




@MainActor
class AppCoordinator: ObservableObject {

    @Published var route: AppRoute = .login // default while checking

    init() {
        let token = AuthManager.shared.getToken()
        let role  = AuthManager.shared.getRole()
        if !token.isEmpty {
            route = role == "admin" ? .admin : .main
        }
        // token empty → stays .login → user must login again to get new token
    }

    func goToMain() {
        withAnimation(.spring()) { route = .main }
    }

    func goToAdmin() {
        withAnimation(.spring()) { route = .admin }
    }

    func logout() {
        AuthManager.shared.logout()
        AppRoute.clear()
        withAnimation(.spring()) { route = .login }
    }

    func leave() {
        withAnimation(.spring()) { route = .leave }
    }
}
