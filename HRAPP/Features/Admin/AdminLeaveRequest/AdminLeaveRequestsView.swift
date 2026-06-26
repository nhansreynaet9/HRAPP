//  AdminLeaveRequestsView.swift

import SwiftUI

struct AdminLeaveRequestsView: View {
    @StateObject private var viewModel = AdminLeaveRequestsViewModel()
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationView {
            ZStack {
                backgroundView
        
                    VStack{
                        AdminStatsBarView()
                        filterBar
                        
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
                
                .padding(.top, 110)

             

                if viewModel.showToast, let msg = viewModel.toastMessage {
                    toastView(msg)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .task {
            await viewModel.fetchRequests()
        }
    }

    // MARK: - Background
    private var backgroundView: some View {
        Group {
            if colorScheme == .dark {
                Color(.systemBackground)
            } else {
                LinearGradient(
                    colors: [
                        Color(red: 0.98, green: 0.98, blue: 0.99),
                        Color(red: 0.94, green: 0.95, blue: 0.97)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
        }
        .ignoresSafeArea()
    }


    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(["all", "pending", "approved", "rejected"], id: \.self) { filter in
                    filterChip(filter)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .background(colorScheme == .dark ? Color(.systemGray6).opacity(0.4) : Color.white)
    }

    private func filterChip(_ filter: String) -> some View {
        let isSelected = viewModel.selectedFilter == filter
        let color = chipColor(for: filter)
        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                viewModel.selectedFilter = filter
            }
        } label: {
            HStack(spacing: 5) {
                if filter == "pending" && viewModel.pendingCount > 0 {
                    Circle().fill(Color.orange).frame(width: 6, height: 6)
                }
                Text(filter.capitalized)
                    .font(.subheadline)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 7)
            .background(isSelected ? color : Color(.tertiarySystemFill))
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }

    private func chipColor(for filter: String) -> Color {
        switch filter {
        case "pending":  return .orange
        case "approved": return .green
        case "rejected": return .red
        default:         return .blue
        }
    }

    private var requestsList: some View {
        List {
            ForEach(viewModel.filteredRequests) { request in
                LeaveRequestCard(request: request) { status in
                    Task { await viewModel.updateStatus(requestId: request.id, status: status) }
                }
                .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
        .refreshable {
            
            Task {
                await viewModel.fetchRequests()
            }
            
        }
    }

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView().scaleEffect(1.2)
            Text("Loading requests…")
                .foregroundColor(.secondary)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 40))
                .foregroundColor(.orange)
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .font(.subheadline)
            Button("Retry") { Task { await viewModel.fetchRequests() } }
                .buttonStyle(.borderedProminent)
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var emptyView: some View {
        VStack(spacing: 12) {
            Image(systemName: "tray.fill")
                .font(.system(size: 44))
                .foregroundColor(.secondary.opacity(0.4))
            Text("No requests found")
                .font(.headline)
                .foregroundColor(.secondary)
            Text("There are no \(viewModel.selectedFilter == "all" ? "" : viewModel.selectedFilter + " ")leave requests.")
                .font(.subheadline)
                .foregroundColor(.secondary.opacity(0.7))
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }


    private func toastView(_ message: String) -> some View {
        VStack {
            Spacer()
            Text(message)
                .font(.subheadline.weight(.medium))
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(
                    message.contains("✓")
                        ? Color.green.opacity(0.92)
                        : Color.red.opacity(0.92)
                )
                .cornerRadius(24)
                .shadow(radius: 8)
                .padding(.bottom, 32)
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .animation(.spring(response: 0.4, dampingFraction: 0.75), value: viewModel.showToast)
        }
    }
}

#Preview {
    AdminLeaveRequestsView()
}
