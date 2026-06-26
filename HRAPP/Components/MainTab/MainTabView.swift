//
//  MainTabView.swift
//  test
//

import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var tabCoordinator: TabCoordinator
    @EnvironmentObject var appCoordinator: AppCoordinator

    var body: some View {
        TabView(selection: Binding(
            get: { tabCoordinator.selectedTab.rawValue },
            set: { tabCoordinator.selectedTab = Tab(rawValue: $0) ?? .Home }
        )) {
            ForEach(Tab.allCases, id: \.rawValue) { tab in
                view(for: tab)
                    .tabItem {
                        Image(systemName: tab.icon)
                        Text(tab.title)
                    }
                    .tag(tab.rawValue)
            }
        }
        .accentColor(.brandGreen)
    }

    @ViewBuilder
    private func view(for tab: Tab) -> some View {
        switch tab {
        case .Home:
            NavigationView {
                HomeView()
            }
            .navigationViewStyle(.stack)
            .environmentObject(appCoordinator)
            .environmentObject(tabCoordinator)

        case .dashboard:
            Dashboard()
                .environmentObject(appCoordinator)
                .environmentObject(tabCoordinator)

        case .leave:
            LeaveView()

        case .profile:
            ProfileView(coordinator: appCoordinator)
                .environmentObject(appCoordinator)
                .environmentObject(tabCoordinator)
        }
    }
}
