//
//  RootView.swift
//  test
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @StateObject private var tabCoordinator = TabCoordinator()
    @State private var showSplash = true

    var body: some View {
        ZStack {
            switch coordinator.route {
            case .login:
                Login().environmentObject(coordinator)
            case .main:
                MainTabView().environmentObject(coordinator).environmentObject(tabCoordinator)
            case .admin:
                AdminTabView().environmentObject(coordinator)
            case .leave:
                LeaveView().environmentObject(coordinator)
            case .attendancehistory:
                AttendanceHistoryView().environmentObject(coordinator)
            }

            if showSplash {
                SplashView()
                    .transition(.opacity)
                    .zIndex(1)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
                withAnimation(.easeOut(duration: 0.5)) {
                    showSplash = false
                }
            }
        }
    }
}
