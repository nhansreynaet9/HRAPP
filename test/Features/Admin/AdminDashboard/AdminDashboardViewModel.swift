//
//  AdminDashboardViewModel.swift
//  test
//

import SwiftUI
import Combine

@MainActor
final class AdminDashboardViewModel: ObservableObject {
    @Published var records:   [AttendanceRecord] = []
    @Published var isLoading: Bool = false

    var presentCount: Int { records.filter { $0.status.lowercased() == "present" }.count }
    var absentCount:  Int { records.filter { $0.status.lowercased() == "absent"  }.count }
    var lateCount:    Int { records.filter { $0.status.lowercased() == "late"    }.count }
    var totalCount:   Int { records.count }

    func load() {
        Task {
            isLoading = true
            do {
                let response = try await APIManager.shared.request(
                    AttendanceResponse.self,
                    endpoint: .attendance,
                    method: .GET
                )
                records = response.records
            } catch {
                print("❌ Failed to load attendance:", error.localizedDescription)
            }
            isLoading = false
        }
    }
}
