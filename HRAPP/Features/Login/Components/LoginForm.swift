//
//  LoginForm.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//

import SwiftUI

struct LoginFormView: View {
    @Binding var isLogin: Bool
    @Binding var email: String
    @Binding var password: String
    @Binding var fullName: String
    @Binding var showPassword: Bool
    let errorMessage: String?
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: 24) {
            AuthTabPicker(isLogin: $isLogin)

            VStack(spacing: 16) {
                if !isLogin {
                    AuthField(icon: "person", placeholder: "Full Name", text: $fullName)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }

                AuthField(icon: "envelope", placeholder: "Email Address", text: $email)
                    .keyboardType(.emailAddress)

                PasswordField(password: $password, showPassword: $showPassword, isLogin: isLogin)

                if let error = errorMessage {
                    AuthErrorLabel(message: error)
                }
            }

            if isLogin {
                Button(action: { HapticManager.shared.triggerImpact(style: .light) }) {
                    Text("Forgot Password?")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(.blue)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 4)
            }
        }
        .padding(20)
        .background(colorScheme == .dark ? Color(.systemGray6).opacity(0.3) : Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(colorScheme == .dark ? Color.white.opacity(0.06) : Color.black.opacity(0.03), lineWidth: 1)
        )
        .shadow(color: .black.opacity(colorScheme == .dark ? 0.2 : 0.03), radius: 20, x: 0, y: 12)
        .padding(.horizontal, 24)
    }
}
