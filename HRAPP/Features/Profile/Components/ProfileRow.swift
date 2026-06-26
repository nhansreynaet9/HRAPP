//
//  ProfileRow.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 26/6/26.
//

import SwiftUI

private let teal = Color(red: 0.06, green: 0.43, blue: 0.34)

struct ProfileRow: View {
    let icon: String
    let title: String
    let iconColor: Color
    var isDestructive: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 9, style: .continuous)
                    .fill(isDestructive
                        ? Color.red.opacity(0.08)
                        : iconColor.opacity(0.10))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(isDestructive ? .red : iconColor)
            }

            Text(title)
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.semibold)
                .foregroundColor(isDestructive ? .red : .primary)

            Spacer()

            if !isDestructive {
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.secondary.opacity(0.3))
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

struct ProfileToggleRow: View {
    let icon: String
    let title: String
    let iconColor: Color
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 9, style: .continuous)
                    .fill(iconColor.opacity(0.10))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(iconColor)
            }

            Toggle(isOn: $isOn) {
                Text(title)
                    .font(.system(.subheadline, design: .rounded))
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
            }
            .tint(teal)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
    }
}
