//
//  TodayUserRow.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//

import SwiftUI

struct TodayUserRow: View {
    let summary: UserAttendanceSummary

    private var status: (label: String, color: Color, icon: String) {
        if summary.presentCount > 0      { return ("Present", .brandGreen, "checkmark.circle.fill") }
        else if summary.lateCount > 0    { return ("Late",    .orange,     "clock.fill") }
        else                             { return ("Absent",  .brandRed,   "xmark.circle.fill") }
    }

    private var formattedTime: String? {
        guard let date = summary.lastSeen else { return nil }
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return f.string(from: date)
    }

    var body: some View {
        HStack(spacing: 14) {
            avatarView
            nameStack
            Spacer()
            statusBadge
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
    }

    private var avatarView: some View {
        ZStack {
            Circle().fill(status.color.opacity(0.12)).frame(width: 44, height: 44)
            Text(summary.username.prefix(1).uppercased())
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundColor(status.color)
        }
    }

    private var nameStack: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(summary.username).font(.system(size: 14, weight: .semibold))
            Text(summary.email).font(.system(size: 12)).foregroundColor(.secondary).lineLimit(1)
        }
    }

    private var statusBadge: some View {
        VStack(alignment: .trailing, spacing: 4) {
            HStack(spacing: 4) {
                Image(systemName: status.icon).font(.system(size: 11, weight: .semibold))
                Text(status.label).font(.system(size: 11, weight: .semibold))
            }
            .foregroundColor(status.color)
            .padding(.horizontal, 8).padding(.vertical, 4)
            .background(status.color.opacity(0.1))
            .clipShape(Capsule())

            if let time = formattedTime {
                Text(time).font(.system(size: 11)).foregroundColor(.secondary)
            }
        }
    }
}
