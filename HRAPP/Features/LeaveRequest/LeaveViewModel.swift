import Foundation
import Combine
import SwiftUI

@MainActor
final class LeaveViewModel: ObservableObject {

    @Published var selectedLeaveType: LeaveType = .sick
    @Published var startDate: Date = .now
    @Published var endDate: Date = .now
    @Published var reason: String = ""

    @Published private(set) var isSubmitting = false
    @Published private(set) var submissionError: String?
    @Published var didSubmitSuccessfully = false
    @Published var leaveRequests: [LeaveRequest] = []
    @Published var selectedDuration: String = "Full day"
    @Published var hasReplacer: Bool = false
    @Published var selectedApprover: String = "Seth SAY"

    var durationTimeLabel: String {
        switch selectedDuration {
        case "Morning":   return "08:00-12:00"
        case "Afternoon": return "13:00-17:00"
        default:          return "08:00-17:00"
        }
    }
    private let service = LeaveService.shared

    private let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()

    private let isoFormatter: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        return f
    }()

    init() {
        loadLeaveRequests()
    }

    var isFormValid: Bool {
        !reason.trimmingCharacters(in: .whitespaces).isEmpty &&
        endDate >= startDate
    }

    var dateRangeError: String? {
        endDate < startDate ? "End date must be after start date." : nil
    }

    var approvedCount: Int  { leaveRequests.filter { $0.status.lowercased() == "approved" }.count }
    var pendingCount: Int   { leaveRequests.filter { $0.status.lowercased() == "pending"  }.count }
    var rejectedCount: Int  { leaveRequests.filter { $0.status.lowercased() == "rejected" }.count }
    var totalPermissions: Int { leaveRequests.count }

    func selectLeaveType(_ type: LeaveType) {
        selectedLeaveType = type
    }

    func submitRequest() {
        guard isFormValid else {
            print("❌ Form invalid")
            return
        }
        guard AuthManager.shared.isLoggedIn else {
            submissionError = "Please login again."
            return
        }

        let payload = LeaveRequest(
            id: "",
            userId: nil,
            leaveType: selectedLeaveType.rawValue,
            dates: generateDateRange(from: startDate, to: endDate),
            dateRange: nil,
            reason: reason,
            status: "pending",
            createdAt: isoFormatter.string(from: Date())
        )

        Task {
            isSubmitting = true
            submissionError = nil
            do {
                try await service.submitLeave(payload)
                print("✅ Leave submitted")
                didSubmitSuccessfully = true
                resetForm()
                loadLeaveRequests()
            } catch {
                print("❌ Submit failed: \(error.localizedDescription)")
                submissionError = error.localizedDescription
            }
            isSubmitting = false
        }
    }

    func loadLeaveRequests() {
        Task {
            do {
                let leaves = try await service.fetchLeaves()
                leaveRequests = leaves.reversed()
            } catch {
                print("❌ Failed loading leaves: \(error.localizedDescription)")
            }
        }
    }

    private func generateDateRange(from start: Date, to end: Date) -> [String] {
        var dates: [String] = []
        var current = start
        let calendar = Calendar.current
        while current <= end {
            dates.append(dateFormatter.string(from: current))
            current = calendar.date(byAdding: .day, value: 1, to: current) ?? current
        }
        return dates
    }

    func resetForm() {
        selectedLeaveType = .sick
        startDate = .now
        endDate = .now
        reason = ""
    }

    func statusColor(for status: String) -> Color {
        switch status.lowercased() {
        case "approved": return .green
        case "pending":  return .orange
        case "rejected": return .red
        default:         return .gray
        }
    }
}
