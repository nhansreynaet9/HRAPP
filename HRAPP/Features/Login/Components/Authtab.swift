//
//  AuthComponents.swift
//  test
//

import SwiftUI

struct AuthTabPicker: View {
    @Binding var isLogin: Bool
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack {
            AuthTabButton(title: "Log In", isSelected: isLogin) {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { isLogin = true }
            }
            AuthTabButton(title: "Sign Up", isSelected: !isLogin) {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { isLogin = false }
            }
        }
        .padding(4)
        .background(
            colorScheme == .dark
                ? Color.white.opacity(0.06)
                : Color.brandGreenLight
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
