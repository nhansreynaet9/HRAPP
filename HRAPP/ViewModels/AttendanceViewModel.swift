//
//  AttendanceViewModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import Foundation
import Combine

@MainActor
final class AttendanceViewModel: ObservableObject {

    @Published private(set) var records: [AttendanceRecord] = []
    @Published private(set) var isLoading: Bool = false
    @Published var alertMessage: String?

    init() {
        load()
    }

    func load() {
        Task {
            isLoading = true
            do {
                records = try await AttendanceService.shared.fetchHistory()
            } catch {
                alertMessage = error.localizedDescription
            }
            isLoading = false
        }
    }

    func refresh() {
        load()
    }

    func punchAction(isPunchIn: Bool) {
        Task {
            isLoading = true
            do {
                try await AttendanceService.shared.punch(isPunchIn: isPunchIn)
            } catch {
                alertMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
}
