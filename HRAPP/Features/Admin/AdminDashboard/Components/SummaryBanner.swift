//
//  SummaryBanner.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//
import SwiftUI

struct SummaryBannerView: View {
    @ObservedObject var viewModel: AdminDashboardViewModel

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(LinearGradient(
                    colors: [.brandGreen, Color(red: 0.05, green: 0.38, blue: 0.24)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))
            Circle().fill(Color.white.opacity(0.06)).frame(width: 180).offset(x: 200, y: -30)
            Circle().fill(Color.white.opacity(0.04)).frame(width: 100).offset(x: 260, y: 40)

            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 6) {
                    Circle().fill(Color.white.opacity(0.5)).frame(width: 6)
                    Text("Live · \(viewModel.selectedFilter.rawValue)")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.white.opacity(0.7))
                        .tracking(0.5)
                }
                Text("Good morning,\nAdmin 👋")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .lineSpacing(2)

                HStack(spacing: 8) {
                    BannerPill(label: "\(viewModel.attendanceRate)% attendance rate",
                               icon: "chart.line.uptrend.xyaxis")
                    BannerPill(label: "\(viewModel.todayCheckedIn) checked in today",
                               icon: "person.badge.clock")
                }
                .padding(.top, 4)
            }
            .padding(24)
        }
        .frame(height: 220)
        .shadow(color: Color.brandGreen.opacity(0.3), radius: 24, x: 0, y: 10)
    }
}

private struct BannerPill: View {
    let label: String
    let icon: String

    var body: some View {
        Label(label, systemImage: icon)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(.white)
            .padding(.horizontal, 12).padding(.vertical, 7)
            .background(Color.white.opacity(0.18))
            .clipShape(Capsule())
    }
}
