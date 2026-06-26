//
//  AuthField.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//
import SwiftUI

struct AuthField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.brandGreen)
                .frame(width: 24)

            TextField(placeholder, text: $text)
                .font(.system(.body, design: .rounded))
                .textInputAutocapitalization(.none)
                .autocorrectionDisabled()
        }
        .authFieldStyle(colorScheme: colorScheme)
    }
}
