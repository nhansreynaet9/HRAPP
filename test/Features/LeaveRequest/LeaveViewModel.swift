import Foundation
import Combine
@MainActor
final class LeaveViewModel: ObservableObject {

    @Published var selectedLeaveType: LeaveType = .sick
    @Published var startDate: Date = .now
    @Published var endDate: Date = .now
    @Published var reason: String = ""

    @Published private(set) var isSubmitting = false
    @Published private(set) var submissionError: String?
    @Published var didSubmitSuccessfully = false

    private let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()

    var isFormValid: Bool {
        !reason.trimmingCharacters(in: .whitespaces).isEmpty &&
        endDate >= startDate
    }

    var dateRangeError: String? {
        endDate < startDate ? "End date must be after start date." : nil
    }

    func selectLeaveType(_ type: LeaveType) {
        selectedLeaveType = type
    }

    func submitRequest() async {
        print("🚀 [LeaveViewModel] submitRequest() called")
        guard isFormValid else {
            print("❌ [LeaveViewModel] Form invalid")
            return
        }

        let token = AuthManager.shared.getToken()
        guard !token.isEmpty else {
            submissionError = "Session expired. Please log in again."
            return
        }

        let payload = LeaveRequest(
            leaveType: selectedLeaveType.rawValue,
            dates: generateDateRange(from: startDate, to: endDate),
            reason: reason
        )
    

        isSubmitting = true
        submissionError = nil

        do {
            try await LeaveService.submitLeave(payload, token: token)
            print("✅ [LeaveViewModel] Success")
            didSubmitSuccessfully = true
            resetForm()
        } catch {
            print("❌ [LeaveViewModel] Failed: \(error.localizedDescription)")
            submissionError = error.localizedDescription
        }

        isSubmitting = false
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
}
