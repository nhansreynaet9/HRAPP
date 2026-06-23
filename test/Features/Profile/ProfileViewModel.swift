//
//  ProfileViewModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import SwiftUI
import Combine

@MainActor
final class ProfileViewModel: ObservableObject {

    @Published var user: UserProfile?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var notificationsEnabled: Bool = true
    @Published var darkMode: Bool = false
    @Published var showLogoutAlert: Bool = false

    private let appCoordinator: AppCoordinator
    private var cancellables = Set<AnyCancellable>()

    init(appCoordinator: AppCoordinator) {
        self.appCoordinator = appCoordinator
        setupStateObservations()
        Task { await fetchProfile() }
    }

    // MARK: - Data

    func fetchProfile() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            user = try await ProfileService.shared.fetchProfile()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Intent Actions

    func handleCameraTap() {
        HapticManager.shared.triggerImpact(style: .light)
    }

    func handleRowNavigationTap() {
        HapticManager.shared.triggerImpact(style: .light)
    }

    func presentLogoutConfirmation() {
        HapticManager.shared.triggerImpact(style: .medium)
        showLogoutAlert = true
    }

    func executeLogout() {
        HapticManager.shared.triggerNotification(type: .success)
        appCoordinator.logout()
    }

    // MARK: - Private

    private func setupStateObservations() {
        $notificationsEnabled
            .dropFirst()
            .sink { _ in HapticManager.shared.triggerImpact(style: .light) }
            .store(in: &cancellables)

        $darkMode
            .dropFirst()
            .sink { _ in HapticManager.shared.triggerImpact(style: .light) }
            .store(in: &cancellables)
    }
}give whole update
