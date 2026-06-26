//
//  AdminTabView.swift
//  test
//
//  Created by Sreynaet.NHAN on 5/6/26.
//

import SwiftUI

enum AdminTab {
    case dashboard
    case attendance
    case leaveRequests
    case assistant
    case profile
}

struct AdminTabView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @State private var selectedTab: AdminTab = .dashboard

    var body: some View {
        TabView(selection: $selectedTab) {

            AdminDashboardView()
                .environmentObject(coordinator)
                .tabItem {
                    Image(systemName: "chart.bar.fill")
                    Text("Dashboard")
                }
                .tag(AdminTab.dashboard)

//            HomeView()
//                .environmentObject(coordinator)
//                .tabItem {
//                    Image(systemName: "clock.fill")
//                    Text("Attendance")
//                }
//                .tag(AdminTab.attendance)

            AdminLeaveRequestsView()
                .tabItem {
                    Image(systemName: "doc.text.fill")
                    Text("Leaves")
                }
                .tag(AdminTab.leaveRequests)

            AdminAIAssistantView()
                .tabItem {
                    Image(systemName: "brain.head.profile")
                    Text("Assistant")
                }
                .tag(AdminTab.assistant)

            ProfileView(coordinator: coordinator)
                .environmentObject(coordinator)
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(AdminTab.profile)
        }
        .accentColor(.brandGreen)
    }
}

#Preview {
    AdminTabView()
        .environmentObject(AppCoordinator())
}
