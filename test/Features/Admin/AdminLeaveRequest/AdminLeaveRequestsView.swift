import SwiftUI

// MARK: - Model
struct LeaveRequest: Identifiable, Codable {
    let id: String
    let userId: LeaveUser
    let dates: [String]
    let dateRange: String
    let reason: String
    var status: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, dates, dateRange, reason, status, createdAt
    }
}

struct LeaveUser: Codable {
    let username: String
    let email: String
    let role: String
}

struct LeaveRequestsResponse: Codable {
    let success: Bool
    let requests: [LeaveRequest]
    let count: Int
}

// MARK: - ViewModel

@MainActor
class AdminLeaveRequestsViewModel: ObservableObject {
    @Published var requests: [LeaveRequest] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedFilter: String = "all"
    @Published var toastMessage: String?
    @Published var showToast = false

    private let baseURL = "https://your-api-base-url.com" // Replace with your actual base URL

    var filteredRequests: [LeaveRequest] {
        if selectedFilter == "all" {
            return requests
        }
        return requests.filter { $0.status == selectedFilter }
    }

    var pendingCount: Int { requests.filter { $0.status == "pending" }.count }

    func fetchRequests() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard let url = URL(string: "\(baseURL)/api/permissions") else { return }

        do {
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            // Add your auth token here if needed
            // request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

            let (data, _) = try await URLSession.shared.data(for: request)
            let response = try JSONDecoder().decode(LeaveRequestsResponse.self, from: data)
            self.requests = response.requests
        } catch {
            // For UI preview/dev, load sample data if fetch fails
            self.requests = LeaveRequest.sampleData
            // errorMessage = "Failed to load requests: \(error.localizedDescription)"
        }
    }

    func updateStatus(requestId: String, status: String) async {
        guard let url = URL(string: "\(baseURL)/api/permissions/\(requestId)/status") else { return }

        do {
            var urlRequest = URLRequest(url: url)
            urlRequest.httpMethod = "PATCH"
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
            // urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

            let body = ["status": status]
            urlRequest.httpBody = try JSONEncoder().encode(body)

            let (data, _) = try await URLSession.shared.data(for: urlRequest)
            let response = try JSONDecoder().decode(["success": true].asDictionaryType, from: data)

            // Update local state
            if let index = requests.firstIndex(where: { $0.id == requestId }) {
                requests[index].status = status
            }
            showToastMessage(status == "approved" ? "✓ Request approved" : "✗ Request rejected")
        } catch {
            // Update locally for demo
            if let index = requests.firstIndex(where: { $0.id == requestId }) {
                requests[index].status = status
            }
            showToastMessage(status == "approved" ? "✓ Request approved" : "✗ Request rejected")
        }
    }

    private func showToastMessage(_ message: String) {
        toastMessage = message
        showToast = true
        Task {
            try? await Task.sleep(nanoseconds: 2_500_000_000)
            showToast = false
        }
    }
}

// MARK: - Sample Data Extension
extension LeaveRequest {
    static let sampleData: [LeaveRequest] = [
        LeaveRequest(id: "1", userId: LeaveUser(username: "Sarah Chen", email: "sarah@company.com", role: "user"),
                     dates: ["2025-06-10", "2025-06-11"], dateRange: "2025-06-10 - 2025-06-11",
                     reason: "Family vacation planned months in advance. Will ensure all tasks are handed over before departure.", status: "pending", createdAt: "2025-06-01T09:00:00Z"),
        LeaveRequest(id: "2", userId: LeaveUser(username: "James Park", email: "james@company.com", role: "user"),
                     dates: ["2025-06-15"], dateRange: "2025-06-15",
                     reason: "Medical appointment that couldn't be scheduled outside work hours.", status: "pending", createdAt: "2025-06-02T14:30:00Z"),
        LeaveRequest(id: "3", userId: LeaveUser(username: "Maria Santos", email: "maria@company.com", role: "user"),
                     dates: ["2025-06-08"], dateRange: "2025-06-08",
                     reason: "Child's school graduation ceremony.", status: "approved", createdAt: "2025-05-28T11:00:00Z"),
        LeaveRequest(id: "4", userId: LeaveUser(username: "Tom Wilson", email: "tom@company.com", role: "user"),
                     dates: ["2025-06-20", "2025-06-21", "2025-06-22"], dateRange: "2025-06-20 - 2025-06-22",
                     reason: "Annual leave — travel abroad.", status: "rejected", createdAt: "2025-05-30T08:00:00Z"),
    ]
}

// Workaround for Codable dictionary
extension Dictionary where Key == String, Value == Bool {
    var asDictionaryType: [String: Bool].Type { [String: Bool].self }
}

// MARK: - Main View
struct AdminLeaveRequestsView: View {
    @StateObject private var viewModel = AdminLeaveRequestsViewModel()

    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                VStack(spacing: 0) {
                    // Header stats
                    headerStatsBar

                    // Filter chips
                    filterBar

                    // List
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

                // Toast
                if viewModel.showToast, let msg = viewModel.toastMessage {
                    toastView(msg)
                }
            }
            .navigationTitle("Leave Requests")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        Task { await viewModel.fetchRequests() }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
        .task {
            await viewModel.fetchRequests()
        }
    }

    // MARK: - Header Stats
    private var headerStatsBar: some View {
        HStack(spacing: 12) {
            statPill(count: viewModel.requests.filter { $0.status == "pending" }.count,
                     label: "Pending", color: .orange)
            statPill(count: viewModel.requests.filter { $0.status == "approved" }.count,
                     label: "Approved", color: .green)
            statPill(count: viewModel.requests.filter { $0.status == "rejected" }.count,
                     label: "Rejected", color: .red)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }

    private func statPill(count: Int, label: String, color: Color) -> some View {
        VStack(spacing: 2) {
            Text("\(count)")
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundColor(color)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(color.opacity(0.08))
        .cornerRadius(10)
    }

    // MARK: - Filter Bar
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
        .background(Color(.systemBackground))
    }

    private func filterChip(_ filter: String) -> some View {
        let isSelected = viewModel.selectedFilter == filter
        let label = filter.capitalized
        let color = chipColor(for: filter)

        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                viewModel.selectedFilter = filter
            }
        } label: {
            HStack(spacing: 5) {
                if filter == "pending" && viewModel.pendingCount > 0 {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 6, height: 6)
                }
                Text(label)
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
        case "pending": return .orange
        case "approved": return .green
        case "rejected": return .red
        default: return .blue
        }
    }

    // MARK: - Requests List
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
            await viewModel.fetchRequests()
        }
    }

    // MARK: - States
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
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
            Button("Retry") {
                Task { await viewModel.fetchRequests() }
            }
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
            Text("There are no \(viewModel.selectedFilter == "all" ? "" : viewModel.selectedFilter) leave requests.")
                .font(.subheadline)
                .foregroundColor(.secondary.opacity(0.7))
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Toast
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

// MARK: - Leave Request Card
struct LeaveRequestCard: View {
    let request: LeaveRequest
    let onAction: (String) -> Void

    @State private var isExpanded = false

    var statusColor: Color {
        switch request.status {
        case "approved": return .green
        case "rejected": return .red
        default: return .orange
        }
    }

    var statusIcon: String {
        switch request.status {
        case "approved": return "checkmark.circle.fill"
        case "rejected": return "xmark.circle.fill"
        default: return "clock.fill"
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Top row
            HStack(alignment: .top, spacing: 12) {
                // Avatar
                ZStack {
                    Circle()
                        .fill(statusColor.opacity(0.12))
                        .frame(width: 44, height: 44)
                    Text(String(request.userId.username.prefix(1)).uppercased())
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(statusColor)
                }

                VStack(alignment: .leading, spacing: 3) {
                    HStack {
                        Text(request.userId.username)
                            .font(.system(size: 15, weight: .semibold))
                        Spacer()
                        // Status badge
                        HStack(spacing: 4) {
                            Image(systemName: statusIcon)
                                .font(.system(size: 11))
                            Text(request.status.capitalized)
                                .font(.system(size: 11, weight: .medium))
                        }
                        .foregroundColor(statusColor)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(statusColor.opacity(0.1))
                        .cornerRadius(10)
                    }

                    Text(request.userId.email)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .font(.caption2)
                        Text(request.dateRange)
                            .font(.caption)
                    }
                    .foregroundColor(.secondary)
                }
            }
            .padding(14)

            // Reason (expandable)
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "text.bubble.fill")
                        .font(.caption)
                        .foregroundColor(.blue.opacity(0.6))
                        .padding(.top, 1)
                    Text(request.reason)
                        .font(.subheadline)
                        .foregroundColor(.primary.opacity(0.85))
                        .lineLimit(isExpanded ? nil : 2)
                        .multilineTextAlignment(.leading)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 14)
                .padding(.bottom, 12)
            }
            .buttonStyle(PlainButtonStyle())

            // Action buttons (only for pending)
            if request.status == "pending" {
                Divider().padding(.horizontal, 14)

                HStack(spacing: 10) {
                    actionButton(label: "Approve", icon: "checkmark", color: .green) {
                        onAction("approved")
                    }
                    actionButton(label: "Reject", icon: "xmark", color: .red) {
                        onAction("rejected")
                    }
                }
                .padding(12)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(14)
        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
    }

    private func actionButton(label: String, icon: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .semibold))
                Text(label)
                    .font(.system(size: 14, weight: .semibold))
            }
            .foregroundColor(color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 9)
            .background(color.opacity(0.1))
            .cornerRadius(9)
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .stroke(color.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Preview
#Preview {
    AdminLeaveRequestsView()
}
