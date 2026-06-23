import SwiftUI

struct LeaveView: View {       

    @StateObject private var viewModel = LeaveViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 25) {
                        leaveTypeSection
                        dateSection
                        reasonSection
                        submitButton
                        Spacer(minLength: 50)
                    }
                    .padding()
                }
            }
            .navigationTitle("New Request")
            .alert("Submitted!", isPresented: $viewModel.didSubmitSuccessfully) {
                Button("OK", role: .cancel) {}
            }
        }
    }

    // MARK: - Leave Type Section
    private var leaveTypeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Select Leave Type")
                .font(.headline)
                .padding(.horizontal, 5)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(LeaveType.allCases, id: \.self) { type in
                        LeaveTypeButton(
                            type: type,
                            isSelected: viewModel.selectedLeaveType == type,
                            onTap: { viewModel.selectLeaveType(type) }
                        )
                    }
                }
                .padding(.horizontal, 5)
            }
        }
    }

    // MARK: - Date Section
    private var dateSection: some View {
        VStack(spacing: 0) {
            DatePickerRow(title: "Start Date", date: $viewModel.startDate)
            Divider().padding(.leading, 55)
            DatePickerRow(title: "End Date", date: $viewModel.endDate)

            if let error = viewModel.dateRangeError {
                Text(error)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .padding([.horizontal, .bottom])
            }
        }
        .background(Color.white)
        .cornerRadius(20)
    }

    // MARK: - Reason Section
    private var reasonSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Reason")
                .font(.headline)
                .padding(.horizontal, 5)

            TextField("Briefly explain your leave...", text: $viewModel.reason, axis: .vertical)
                .lineLimit(4, reservesSpace: true)
                .padding()
                .background(Color.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black.opacity(0.05), lineWidth: 1)
                )
        }
    }

    // MARK: - Submit Button
    private var submitButton: some View {
        Button {
            Task { await viewModel.submitRequest() }
        } label: {
            Group {
                if viewModel.isSubmitting {
                    ProgressView().tint(.white)
                } else {
                    Text("Submit Request").font(.headline)
                }
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(
                viewModel.isFormValid
                    ? Color.blue.gradient
                    : LinearGradient(colors: [.gray], startPoint: .leading, endPoint: .trailing)
            )
            .cornerRadius(20)
            .shadow(color: .blue.opacity(viewModel.isFormValid ? 0.3 : 0), radius: 10, x: 0, y: 5)
        }
        .disabled(!viewModel.isFormValid || viewModel.isSubmitting)
        .padding(.top, 10)
    }
}
