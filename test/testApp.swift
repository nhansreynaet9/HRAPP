import SwiftUI

@main
struct testApp: App {
    // 1. Create a state to track if the user is logged in
    @State private var isAuthenticated = false

    var body: some Scene {
        WindowGroup {
            // 2. Add logic to switch between screens
            if isAuthenticated {
                MainTabView()
            } else {
                // Pass the binding so the login button can change it
                Login(isLoggedIn: $isAuthenticated)
            }
        }
    }
}
