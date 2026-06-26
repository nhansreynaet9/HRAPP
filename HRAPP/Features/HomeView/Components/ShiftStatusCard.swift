//
//  ShiftStatusCard.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import SwiftUI

struct ShiftStatusCard: View {
    @ObservedObject var viewModel: AttendanceViewModel
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Today's Schedule")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(.secondary)
                        .textCase(.uppercase)
                        .tracking(0.5)
                    
                    Text("08:00 AM - 05:00 PM")
                        .font(.system(.subheadline, design: .rounded))
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                // Live Dynamic Status Badge
                Text(viewModel.records.first?.status.capitalized ?? "Not Clocked In")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.tealPrimary.opacity(0.1))
                    .foregroundColor(.tealPrimary)
                    .clipShape(Capsule())
            }
            
            // Premium Linear Progress Bar
            VStack(alignment: .leading, spacing: 6) {
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.secondary.opacity(0.1))
                            .frame(height: 6)
                        
                        Capsule()
                            .fill(LinearGradient(colors: [.tealPrimary, .tealDark], startPoint: .leading, endPoint: .trailing))
                            .frame(width: geo.size.width * (viewModel.records.isEmpty ? 0.0 : 0.65), height: 6)
                    }
                }
                .frame(height: 6)
                
                HStack {
                    Text("Shift: 9h total")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(viewModel.records.isEmpty ? "0% completed" : "65% completed")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundColor(.tealPrimary)
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(colorScheme == .dark ? Color(.systemBackground).opacity(0.4) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(colorScheme == .dark ? Color.white.opacity(0.08) : Color.black.opacity(0.03), lineWidth: 1)
        )
        .shadow(color: .black.opacity(colorScheme == .dark ? 0.15 : 0.02), radius: 8, x: 0, y: 4)
    }
}
