//
//  TodayActivitySection.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//

import SwiftUI

struct TodayActivitySection: View {
    @ObservedObject var viewModel: AdminDashboardViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header
            tallies
            content
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Today's Activity").font(.system(size: 16, weight: .bold))
                Text("Who punched in today").font(.system(size: 12)).foregroundColor(.secondary)
            }
            Spacer()
            HStack(spacing: 5) {
                Circle().fill(Color.brandGreen).frame(width: 7)
                    .overlay(Circle().stroke(Color.brandGreen.opacity(0.3), lineWidth: 4))
                Text("Live").font(.system(size: 11, weight: .semibold)).foregroundColor(.brandGreen)
            }
            .padding(.horizontal, 10).padding(.vertical, 5)
            .background(Color.brandGreen.opacity(0.08))
            .clipShape(Capsule())
        }
    }

    private var tallies: some View {
        HStack(spacing: 10) {
            TodayTallyPill(label: "Present", count: viewModel.todayPresentCount, color: .brandGreen)
            TodayTallyPill(label: "Late",    count: viewModel.todayLateCount,    color: .orange)
            TodayTallyPill(label: "Absent",  count: viewModel.todayAbsentCount,  color: .brandRed)
            Spacer()
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.todaySummaries.isEmpty {
            emptyState
        } else {
            listCard
        }
    }

    private var emptyState: some View {
        VStack(spacing: 10) {
            Image(systemName: "clock.badge.questionmark")
                .font(.system(size: 30, weight: .light))
                .foregroundColor(.secondary.opacity(0.4))
            Text("No punch-ins recorded yet today")
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var listCard: some View {
        VStack(spacing: 0) {
            ForEach(Array(viewModel.todaySummaries.enumerated()), id: \.element.id) { index, summary in
                TodayUserRow(summary: summary)
                if index < viewModel.todaySummaries.count - 1 {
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
