//
//  testApp.swift
//  test
//

import SwiftUI

@main
struct testApp: App {
    @StateObject private var coordinator = AppCoordinator()
    let isLogin = UserDefaults.standard.bool(forKey: "hasSeenOnboarding")
    
    
    var body: some Scene {
        WindowGroup {
            
            if isLogin{
                RootView()
                    .environmentObject(coordinator)
            }else{
                Login()
                    .environmentObject(coordinator)
            }
            
           
        }
    }
}
