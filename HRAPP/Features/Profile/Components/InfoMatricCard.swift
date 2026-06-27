//
//  InfoMatrixCard.swift
//

import SwiftUI

private let teal = Color(red: 0.06, green: 0.43, blue: 0.34)

struct LeaveBalance {
    let type: String
    let used: Int
    let total: Int
    let color: Color
}

struct InfoMatrixCard: View {
    let joinDate: String
//    var leaveBalances: [LeaveBalance] = [
//        LeaveBalance(type: "Annual leave",  used: 12, total: 20, color: teal),
//        LeaveBalance(type: "Sick leave",    used: 3,  total: 12, color: Color(.systemOrange)),
//        LeaveBalance(type: "Casual leave",  used: 8,  total: 10, color: Color(red: 0.22, green: 0.54, blue: 0.87))
//    ]

    @Environment(\.colorScheme) private var colorScheme

//    private var totalRemaining: Int {
//        leaveBalances.reduce(0) { $0 + ($1.total - $1.used) }
//    }

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Stats row
            HStack(spacing: 0) {
                InfoCell(icon: "calendar",   value: joinDate,                  label: "Joined")
                cellDivider
//                InfoCell(icon: "sun.max.fill", value: "\(totalRemaining) days", label: "Leave left")
                cellDivider
                InfoCell(icon: "star.fill",  value: "4.9",                     label: "Rating")
            }
            .padding(.vertical, 4)

            // MARK: Divider
            Rectangle()
                .fill(colorScheme == .dark
                    ? Color.white.opacity(0.07)
                    : Color.black.opacity(0.05))
                .frame(height: 0.5)
                .padding(.horizontal, 16)

            // MARK: Leave balance bars
            VStack(spacing: 10) {
//                ForEach(leaveBalances, id: \.type) { balance in
//                    LeaveBarRow(balance: balance)
//                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(colorScheme == .dark
                    ? Color.white.opacity(0.07)
                    : Color.black.opacity(0.05), lineWidth: 1)
        )
    }

    private var cellDivider: some View {
        Rectangle()
            .fill(colorScheme == .dark ? Color.white.opacity(0.08) : Color.black.opacity(0.05))
            .frame(width: 0.5)
            .padding(.vertical, 14)
    }
}

// MARK: - Leave Bar Row

struct LeaveBarRow: View {
    let balance: LeaveBalance
    @State private var animatedProgress: CGFloat = 0

    private var progress: CGFloat {
        guard balance.total > 0 else { return 0 }
        return CGFloat(balance.used) / CGFloat(balance.total)
    }

    var body: some View {
        VStack(spacing: 5) {
            HStack {
                Text(balance.type)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
                Spacer()
                Text("\(balance.total - balance.used) / \(balance.total) days left")
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundColor(balance.color)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(balance.color.opacity(0.12))
                        .frame(height: 6)

                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(balance.color)
                        .frame(width: geo.size.width * animatedProgress, height: 6)
                }
            }
            .frame(height: 6)
        }
        .onAppear {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.8).delay(0.2)) {
                animatedProgress = progress
            }
        }
    }
}

// MARK: - Info Cell

private struct InfoCell: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(Color(red: 0.06, green: 0.43, blue: 0.34).opacity(0.10))
                    .frame(width: 30, height: 30)
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(red: 0.06, green: 0.43, blue: 0.34))
            }
            Text(value)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Text(label)
                .font(.system(size: 10, weight: .semibold, design: .rounded))
                .foregroundColor(.secondary)
                .textCase(.uppercase)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
    }
}
