import SwiftUI
import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var records: [AttendanceRecord] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedNewsTab = 0

    private var hasFetched = false

    let newsTabs = ["News", "Update", "Promotion"]

    let features: [[HomeFeatureItem]] = [
        [
            HomeFeatureItem(title: "Leave Request",     icon: "figure.walk.departure",             destination: .leave),
            HomeFeatureItem(title: "Payslip",           icon: "dollarsign.circle.fill",            destination: .payslip),
            HomeFeatureItem(title: "Contacts",          icon: "person.text.rectangle.fill",        destination: .contacts),
        ],
        [
            HomeFeatureItem(title: "Scan QR",           icon: "qrcode.viewfinder",                 destination: .scanQR),
            HomeFeatureItem(title: "Assets",            icon: "desktopcomputer",                   destination: .assets),
            HomeFeatureItem(title: "HR Ticket",         icon: "checklist",                         destination: .hrTicket),
        ],
        [
            HomeFeatureItem(title: "Attendance",        icon: "arrow.left.arrow.right.circle.fill", destination: .attendance),
            HomeFeatureItem(title: "Conflict Interest", icon: "dollarsign.arrow.circlepath",        destination: .conflictInterest),
            HomeFeatureItem(title: "Mission Check",     icon: "mappin.and.ellipse",                 destination: .missionCheck),
        ],
    ]

    // MARK: - Computed

    var todayRecord: AttendanceRecord? { records.first }

    var punchInDisplay: String {
        todayRecord.map { $0.punchInTime.formattedAttendanceTime() } ?? "--:--"
    }

    var punchOutDisplay: String {
        todayRecord?.punchOutTime?.formattedAttendanceTime() ?? "--:--"
    }

    var punchInLabel: String {
        todayRecord?.status.capitalized ?? "No Scan"
    }

    var punchInLabelColor: Color {
        todayRecord?.status.lowercased() == "late" ? .brandRed : .brandGreen
    }

    var punchOutLabel: String {
        todayRecord?.punchOutTime != nil ? "Punched Out" : "No Scan"
    }

    init() {
        // Do NOT load here — token may not be ready from Keychain yet
    }

    // MARK: - Intent

    func loadAttendanceOnce() {
        guard !hasFetched else { return } // prevents refetch on screen return
        hasFetched = true
        loadAttendance()
    }

    func loadAttendance() {
        Task {
            isLoading = true
            errorMessage = nil
            defer { isLoading = false }
            do {
                records = try await AttendanceService.shared.fetchHistory()
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }

    func selectNewsTab(_ index: Int) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            selectedNewsTab = index
        }
    }
}
