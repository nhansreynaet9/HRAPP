//
//  testApp.swift
//  test
//

import SwiftUI

@main
struct testApp: App {
    @StateObject private var coordinator = AppCoordinator()

    
    var body: some Scene {
        WindowGroup {

                RootView()
                    .environmentObject(coordinator)

        }
    }
}
