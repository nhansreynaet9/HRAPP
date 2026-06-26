//
//  AdminLeaveRequestViewModel.swift
//  test
//

import Combine
import SwiftUI

@MainActor
class AdminLeaveRequestsViewModel: ObservableObject {
    @Published var requests: [LeaveRequest] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedFilter: String = "all"
    @Published var toastMessage: String?
    @Published var showToast = false

    private let service = PermissionService.shared

    init() {
        Task { await fetchRequests() }
    }

    var filteredRequests: [LeaveRequest] {
        guard selectedFilter != "all" else { return requests }
        return requests.filter { $0.status == selectedFilter }
    }

    var pendingCount: Int { requests.filter { $0.status == "pending" }.count }

    func fetchRequests() async {
        
        
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            requests = try await service.fetchRequests()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func updateStatus(requestId: String, status: String) async {
        do {
            try await service.updateStatus(id: requestId, status: status)
            if let idx = requests.firstIndex(where: { $0.id == requestId }) {
                requests[idx].status = status
            }
            showToastMessage(status == "approved" ? "✓ Request approved" : "✗ Request rejected")
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func showToastMessage(_ message: String) {
        toastMessage = message
        withAnimation { showToast = true }
        Task {
            try? await Task.sleep(nanoseconds: 2_500_000_000)
            withAnimation { showToast = false }
        }
    }
}
