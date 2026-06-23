//
//  LeaveTypeButton.swift
//  test
//
//  Created by Sreynaet.NHAN on 21/5/26.
//

import SwiftUI

struct LeaveTypeButton: View {
    let type: LeaveType
    let isSelected: Bool
    let onTap: () -> Void

    private var color: Color {
        switch type {
        case .sick:   return .orange
        case .annual: return .blue
        case .casual: return .green
        case .other:  return .gray
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 10) {
                Image(systemName: type.icon)
                    .font(.title2)
                Text(type.rawValue)
                    .font(.caption)
                    .fontWeight(.bold)
            }
            .frame(width: 85, height: 85)
            .background(isSelected ? color : Color.white)
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
            .shadow(color: .black.opacity(isSelected ? 0.15 : 0.02), radius: 8, x: 0, y: 4)
        }
    }
}
