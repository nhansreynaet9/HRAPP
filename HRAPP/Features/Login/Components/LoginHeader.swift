//
//  LoginHeader.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//
import SwiftUI

struct LoginHeaderView: View {
    let isLogin: Bool
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: 16) {
            Image("AppLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 160)
                .padding(.bottom, 4)

            VStack(spacing: 6) {
                Text(isLogin ? "Welcome Back" : "Create Account")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)

                Text(isLogin ? "Sign in to manage your workforce" : "Join HRAPP and start scaling")
                    .font(.system(.subheadline, design: .rounded))
                    .fontWeight(.medium)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
        }
        .padding(.top, 50)
    }
}
