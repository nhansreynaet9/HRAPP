//
//  HomeAttendanceCard.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//

import SwiftUI

struct HomeAttendanceCard: View {
    @ObservedObject var viewModel: HomeViewModel
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(Date().formatted(.dateTime.weekday(.wide).day().month(.abbreviated).year()))
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                Spacer()
                Image(systemName: "arrow.up.left.and.arrow.down.right")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 14)

            Divider().padding(.horizontal, 16)

            if viewModel.isLoading {
                ProgressView()
                    .padding(.vertical, 24)
            } else if let error = viewModel.errorMessage {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.vertical, 24)
            } else {
                HStack(spacing: 0) {
                    PunchTimeCell(
                        icon: "figure.walk",
                        time: viewModel.punchInDisplay,
                        label: viewModel.punchInLabel,
                        labelColor: viewModel.punchInLabelColor,
                        iconColor: .brandRed,
                        alignment: .leading
                    )
                    Spacer()
                    PunchTimeCell(
                        icon: "figure.walk",
                        time: viewModel.punchOutDisplay,
                        label: viewModel.punchOutLabel,
                        labelColor: viewModel.punchOutDisplay == "--:--" ? .secondary : .brandRed,
                        iconColor: viewModel.punchOutDisplay == "--:--" ? .secondary : .brandRed,
                        alignment: .trailing
                    )
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            }
        }
        .background(colorScheme == .dark ? Color(.systemGray6) : .white)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(colorScheme == .dark ? 0.2 : 0.06), radius: 10, x: 0, y: 4)
        .task {
            viewModel.loadAttendance()
        }
    }
}
