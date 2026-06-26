//
//  AuthTabButton.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//
import SwiftUI

struct AuthTabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    isSelected
                        ? (colorScheme == .dark ? Color(.systemGray5).opacity(0.5) : Color.white)
                        : Color.clear
                )
                .foregroundColor(isSelected ? .brandGreen : .secondary.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .shadow(
                    color: .black.opacity(isSelected && colorScheme == .light ? 0.04 : 0),
                    radius: 4, x: 0, y: 2
                )
        }
    }
}
