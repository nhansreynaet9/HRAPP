//
//  LoginBackgroundView.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//
import SwiftUI
struct LoginBackgroundView: View {
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        Group {
            if colorScheme == .dark {
                Color(.systemBackground)
            } else {
                LinearGradient(
                    colors: [Color.brandGreenLight, Color.brandGreenLight.opacity(0.6)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
        }
        .ignoresSafeArea()
    }
}
