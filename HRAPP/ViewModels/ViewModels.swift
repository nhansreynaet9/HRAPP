////
////  AuthViewModel.swift
////  test
////
////  Created by Sreynaet.NHAN on 13/5/26.
////
//
//import SwiftUI
//import Combine
//
//@MainActor
//final class AuthViewModel: ObservableObject {
//
//    @Published var isLoading = false
//    @Published var errorMessage: String?
//
//    func login(email: String, password: String) async -> AuthResponse? {
//        isLoading = true
//        errorMessage = nil
//        defer { isLoading = false }
//
//        do {
//            return try await AuthService.shared.login(email: email, password: password)
//        } catch let error as NetworkError {
//            errorMessage = error.localizedDescription
//            print("❌ Login failed:", error.localizedDescription)
//            return nil
//        } catch {
//            errorMessage = error.localizedDescription
//            return nil
//        }
//    }
//
//    func handleAuth(
//        isLogin: Bool,
//        email: String,
//        password: String,
//        fullName: String,
//        coordinator: AppCoordinator
//    ) {
//        if isLogin {
//            Task {
//                guard let response = await login(email: email, password: password) else { return }
//                if response.success {
//                    if let token = response.accessToken { AuthManager.shared.saveToken(token) }
//                    if let role = response.user?.role {
//                        AuthManager.shared.saveRole(role)
//                        role == "admin" ? coordinator.goToAdmin() : coordinator.goToMain()
//                    }
//                } else {
//                    errorMessage = response.message
//                }
//            }
//        } else {
//            print("Signup requested for \(fullName)")
//        }
//    }
//}
