import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            // 1. HOME
            Home()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }

            // 2. DASHBOARD
            Dashboard()
                .tabItem {
                    Image(systemName: "square.grid.2x2.fill")
                    Text("Dashboard")
                }

            // 3. LEAVE REQUESTS
            Leave()
                .tabItem {
                    Image(systemName: "calendar.badge.plus")
                    Text("Leave")
                }

            // 4. PROFILE
            Profile()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
        .accentColor(.blue) // Keeps the active tab looking premium
    }
}



#Preview {
    MainTabView()
}
