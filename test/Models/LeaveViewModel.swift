//
//  LeaveViewModel.swift
//  test
//
//  Created by Sreynaet.NHAN on 21/5/26.
//

import Foundation
import Combine
@MainActor
final class LeaveViewModel: ObservableObject {
    
    // MARK: - Form State
    @Published var selectedLeaveType: LeaveType = .sick
    @Published var startDate: Date = .now
    @Published var endDate: Date = .now
    @Published var reason: String = ""
    
    // MARK: - Submission State
    @Published private(set) var isSubmitting = false
    @Published private(set) var submissionError: String?
    @Published private(set) var didSubmitSuccessfully = false
    
    // MARK: - Validation
    var isFormValid: Bool {
        !reason.trimmingCharacters(in: .whitespaces).isEmpty &&
        endDate >= startDate
    }
    
    var dateRangeError: String? {
        endDate < startDate ? "End date must be after start date." : nil
    }
    
    // MARK: - Actions
    func selectLeaveType(_ type: LeaveType) {
        selectedLeaveType = type
    }
    
    func submitRequest() async {
        guard isFormValid else { return }
        isSubmitting = true
        submissionError = nil
        didSubmitSuccessfully = false
        
        do {
            try await Task.sleep(nanoseconds: 1_000_000_000) // replace with real API call
            didSubmitSuccessfully = true
            resetForm()
        } catch {
            submissionError = error.localizedDescription
        }
        isSubmitting = false
    }
    
    func resetForm() {
        selectedLeaveType = .sick
        startDate = .now
        endDate = .now
        reason = ""
    }
}
