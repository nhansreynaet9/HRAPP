//  AdminLeaveRequestsView.swift

import SwiftUI

struct AdminLeaveRequestsView: View {
    @StateObject private var viewModel = AdminLeaveRequestsViewModel()

    var body: some View {
        
        NavigationStack {
            ZStack {
           

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Header card
                        headerCard

                        // Stats
                        AdminStatsBarView()

                        // Filter bar
                        filterBar

                        // Content
                        if viewModel.isLoading {
                            loadingView
                        } else if let error = viewModel.errorMessage {
                            errorView(error)
                        } else if viewModel.filteredRequests.isEmpty {
                            emptyView
                        } else {
                            requestsList
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 48)
                    
                }

                if viewModel.showToast, let msg = viewModel.toastMessage {
                    toastView(msg)
                }
            }
            .navigationBarHidden(true)
        }
        .task {
            await viewModel.fetchRequests()
        }
    }

    private var headerCard: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.brandGreen.opacity(0.15))
                    .frame(width: 44, height: 44)
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.brandGreen)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Leave Requests")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.primary)
                Text("\(viewModel.requests.count) total requests")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Pending badge
            if viewModel.pendingCount > 0 {
                HStack(spacing: 4) {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 6, height: 6)
                    Text("\(viewModel.pendingCount) pending")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.orange)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Color.orange.opacity(0.10))
                .clipShape(Capsule())
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(.separator).opacity(0.4), lineWidth: 0.5)
        )
    }

    // MARK: - Filter Bar
    private var filterBar: some View {
        HStack(spacing: 6) {
            ForEach(["all", "pending", "approved", "rejected"], id: \.self) { filter in
                filterChip(filter)
            }
        }
        .padding(4)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color(.separator).opacity(0.4), lineWidth: 0.5)
        )
    }

    private func filterChip(_ filter: String) -> some View {
        let isSelected = viewModel.selectedFilter == filter
        let color = chipColor(for: filter)
        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                viewModel.selectedFilter = filter
            }
        } label: {
            HStack(spacing: 4) {
                if filter == "pending" && viewModel.pendingCount > 0 {
                    Circle()
                        .fill(isSelected ? Color.white : Color.orange)
                        .frame(width: 5, height: 5)
                }
                Text(filter.capitalized)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(isSelected ? .white : .secondary)
            }
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .background(
                isSelected
                    ? RoundedRectangle(cornerRadius: 10, style: .continuous).fill(color)
                    : RoundedRectangle(cornerRadius: 10, style: .continuous).fill(Color.clear)
            )
        }
        .buttonStyle(.plain)
    }

    private func chipColor(for filter: String) -> Color {
        switch filter {
        case "pending":  return .orange
        case "approved": return .brandGreen
        case "rejected": return .brandRed
        default:         return .brandGreen
        }
    }

    // MARK: - List
    private var requestsList: some View {
        VStack(spacing: 12) {
            ForEach(viewModel.filteredRequests) { request in
                LeaveRequestCard(request: request) { status in
                    Task { await viewModel.updateStatus(requestId: request.id, status: status) }
                }
            }
        }
        .refreshable {
            await viewModel.fetchRequests()
        }
    }

    // MARK: - Loading
    private var loadingView: some View {
        VStack(spacing: 12) {
            ProgressView().tint(.brandGreen).scaleEffect(1.2)
            Text("Loading requests…")
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }

    // MARK: - Error
    private func errorView(_ message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 36, weight: .light))
                .foregroundColor(.orange)
            Text(message)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            Button("Retry") {
                Task { await viewModel.fetchRequests() }
            }
            .font(.system(size: 13, weight: .semibold))
            .foregroundColor(.brandGreen)
            .padding(.horizontal, 20)
            .padding(.vertical, 9)
            .background(Color.brandGreen.opacity(0.10))
            .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }

    // MARK: - Empty
    private var emptyView: some View {
        VStack(spacing: 10) {
            Image(systemName: "tray.fill")
                .font(.system(size: 36, weight: .light))
                .foregroundColor(.secondary.opacity(0.4))
            Text("No requests found")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.primary)
            Text("No \(viewModel.selectedFilter == "all" ? "" : viewModel.selectedFilter + " ")leave requests yet.")
                .font(.system(size: 12))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(.separator).opacity(0.4), lineWidth: 0.5)
        )
    }

    // MARK: - Toast
    private func toastView(_ message: String) -> some View {
        VStack {
            Spacer()
            HStack(spacing: 8) {
                Image(systemName: message.contains("✓") ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.system(size: 14, weight: .semibold))
                Text(message)
                    .font(.system(size: 13, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(
                message.contains("✓")
                    ? Color.brandGreen
                    : Color.brandRed
            )
            .clipShape(Capsule())
            .padding(.bottom, 32)
            .transition(.move(edge: .bottom).combined(with: .opacity))
            .animation(.spring(response: 0.4, dampingFraction: 0.75), value: viewModel.showToast)
        }
    }
}

#Preview {
    AdminLeaveRequestsView()
}
