//
//  LoginView.swift
//  test
//

import SwiftUI

struct Login: View {

    @StateObject private var authVM = AuthViewModel()
    @EnvironmentObject var coordinator: AppCoordinator

    @State private var isLogin = true
    @State private var email = ""
    @State private var password = ""
    @State private var fullName = ""
    @State private var showPassword = false
    @State private var appeared = false

    var body: some View {
        ZStack {
            backgroundView
            ScrollView(showsIndicators: false) {
                VStack(spacing: 36) {
                    headerSection
                    formSection
                    submitButton
                }
                .padding(.bottom, 30)
            }
        }
        .offset(y: appeared ? 0 : UIScreen.main.bounds.height)
        .animation(.spring(response: 0.6, dampingFraction: 0.85), value: appeared)
        .onAppear {
            appeared = true
        }
    }

    private var headerSection: some View {
        LoginHeaderView(isLogin: isLogin)
    }

    private var formSection: some View {
        LoginFormView(
            isLogin: $isLogin,
            email: $email,
            password: $password,
            fullName: $fullName,
            showPassword: $showPassword,
            errorMessage: authVM.errorMessage
        )
    }

    private var submitButton: some View {
        LoginSubmitButton(isLoading: authVM.isLoading, isLogin: isLogin, isDisabled: false) {
            HapticManager.shared.triggerImpact(style: .medium)
            authVM.handleAuth(
                isLogin: isLogin,
                email: email,
                password: password,
                fullName: fullName,
                coordinator: coordinator
            )
        }
        .disabled(authVM.isLoading || email.isEmpty || password.isEmpty)
        .padding(.horizontal, 24)
    }

    private var backgroundView: some View {
        LoginBackgroundView()
    }
}
