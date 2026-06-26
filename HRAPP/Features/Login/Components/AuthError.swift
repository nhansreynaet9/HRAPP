//
//  AuthError.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//
import SwiftUI

struct AuthErrorLabel: View {
    let message: String

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.caption)
            Text(message)
                .font(.system(.caption, design: .rounded))
                .fontWeight(.medium)
        }
        .foregroundColor(.brandRed)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 4)
        .transition(.opacity)
    }
}
