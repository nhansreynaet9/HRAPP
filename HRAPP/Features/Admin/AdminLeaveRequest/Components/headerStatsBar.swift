import SwiftUI

struct AdminStatsBarView: View {
    @StateObject private var viewModel = AdminLeaveRequestsViewModel()

    private var pendingCount:  Int { viewModel.requests.filter { $0.status == "pending"  }.count }
    private var approvedCount: Int { viewModel.requests.filter { $0.status == "approved" }.count }
    private var rejectedCount: Int { viewModel.requests.filter { $0.status == "rejected" }.count }

    var body: some View {
        HStack(spacing: 12) {
            statCard(icon: "clock.fill",          count: pendingCount,  title: "Pending",  color: .orange)
            statCard(icon: "checkmark.circle.fill", count: approvedCount, title: "Approved", color: .brandGreen)
            statCard(icon: "xmark.circle.fill",    count: rejectedCount, title: "Rejected",  color: .brandRed)
        }
    }

    private func statCard(icon: String, count: Int, title: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(color.opacity(0.10))
                    .frame(width: 36, height: 36)
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(color)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("\(count)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color(.separator).opacity(0.4), lineWidth: 0.5)
        )
    }
}
