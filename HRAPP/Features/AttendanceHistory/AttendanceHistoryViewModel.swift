//
//  AttendanceHistoryViewModel.swift
//  test
//

import SwiftUI
import Combine
@MainActor
final class AttendanceHistoryViewModel: ObservableObject {

    @Published var records: [AttendanceRecord] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    func load() {
        Task {
            isLoading = true
            defer { isLoading = false }
            do {
                records = try await AttendanceService.shared.fetchHistory()
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
