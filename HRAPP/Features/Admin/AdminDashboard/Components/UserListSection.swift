//
//  UserListSection.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//

import SwiftUI

struct UserListSection: View {
    @ObservedObject var viewModel: AdminDashboardViewModel
    @Binding var selectedTab: StatusTab

    enum StatusTab: String, CaseIterable {
        case all     = "All"
        case present = "Present"
        case late    = "Late"
        case absent  = "Absent"

        func color() -> Color {
            switch self {
            case .all:     return .purple
            case .present: return .brandGreen
            case .late:    return .orange
            case .absent:  return .brandRed
            }
        }
    }

    private var displayedUsers: [UserAttendanceSummary] {
        switch selectedTab {
        case .all:     return viewModel.filteredSummaries
        case .present: return viewModel.presentUsers
        case .late:    return viewModel.lateUsers
        case .absent:  return viewModel.absentUsers
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header
            tabBar
            content
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("User Overview").font(.system(size: 16, weight: .bold))
            Text(viewModel.selectedFilter.rawValue).font(.system(size: 12)).foregroundColor(.secondary)
        }
    }

    private var tabBar: some View {
        HStack(spacing: 8) {
            ForEach(StatusTab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) { selectedTab = tab }
                } label: {
                    HStack(spacing: 5) {
                        Circle().fill(tab.color()).frame(width: 6)
                        Text(tab.rawValue)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(selectedTab == tab ? tab.color() : .secondary)
                    }
                    .padding(.horizontal, 12).padding(.vertical, 7)
                    .background(selectedTab == tab ? tab.color().opacity(0.1) : Color.clear)
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(selectedTab == tab ? tab.color().opacity(0.3) : Color.clear, lineWidth: 1))
                }
            }
            Spacer()
            Text("\(displayedUsers.count) people")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.secondary)
        }
    }

    @ViewBuilder
    private var content: some View {
        if displayedUsers.isEmpty {
            emptyState
        } else {
            listCard
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "person.slash")
                .font(.system(size: 36, weight: .light))
                .foregroundColor(.secondary.opacity(0.5))
            Text("No users in this category")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 48)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var listCard: some View {
        VStack(spacing: 0) {
            ForEach(Array(displayedUsers.enumerated()), id: \.element.id) { index, summary in
                AdminUserAttendanceRow(summary: summary)
                if index < displayedUsers.count - 1 {
                    Divider().padding(.leading, 66).opacity(0.5)
                }
            }
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.black.opacity(0.05), lineWidth: 0.5))
        .shadow(color: .black.opacity(0.04), radius: 12, x: 0, y: 4)
    }
}
