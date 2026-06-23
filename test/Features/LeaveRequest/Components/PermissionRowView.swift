//
//  PermissionRowView.swift
//  test
//
//  Created by Sreynaet.NHAN on 21/5/26.
//
import SwiftUI

struct PermissionRowView: View {
    let permission: Permission
    let onToggleStatus: () -> Void
    
    var body: some View {
        HStack(spacing: 14) {
            Circle()
                .fill(statusColor)
                .frame(width: 10, height: 10)
            
            VStack(alignment: .leading, spacing: 3) {
                Text(permission.name)
                    .font(.body)
                    .fontWeight(.medium)
                
                Text(permission.status.rawValue.capitalized)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Button(action: onToggleStatus) {
                Image(systemName: permission.status == .active ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(permission.status == .active ? .green : .gray)
                    .font(.title3)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 4)
    }
    
    private var statusColor: Color {
        switch permission.status {
        case .active:   return .green
        case .inactive: return .gray
        case .pending:  return .orange
        }
    }
}
