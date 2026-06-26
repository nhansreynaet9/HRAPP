//
//  PasswordField.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//

import SwiftUI
struct PasswordField: View {
    @Binding var password: String
    @Binding var showPassword: Bool
    let isLogin: Bool
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "lock")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.brandGreen)
                .frame(width: 24)

            Group {
                if showPassword {
                    TextField("Password", text: $password)
                } else {
                    SecureField("Password", text: $password)
                }
            }
            .font(.system(.body, design: .rounded))
            .textContentType(isLogin ? .password : .newPassword)

            Button(action: {
                HapticManager.shared.triggerImpact(style: .light)
                showPassword.toggle()
            }) {
                Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary.opacity(0.5))
            }
        }
        .authFieldStyle(colorScheme: colorScheme)
    }
}
