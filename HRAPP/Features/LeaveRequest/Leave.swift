//
//  LeaveView.swift
//

import SwiftUI


private let teal = Color(red: 0.06, green: 0.43, blue: 0.34)
private let tealLight = Color(red: 0.88, green: 0.96, blue: 0.93)



struct LeaveView: View {

    @StateObject private var viewModel = LeaveViewModel()
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color(.systemBackground) : tealLight)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: Absence Type — 2×2 card grid
                    LeaveFieldLabel(text: "Absence type")
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible(), spacing: 10),
                            GridItem(.flexible(), spacing: 10)
                        ],
                        spacing: 10
                    ) {
                        ForEach(LeaveType.allCases, id: \.self) { type in
                            LeaveTypeButton(
                                type: type,
                                isSelected: viewModel.selectedLeaveType == type,
                                onTap: {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                                        viewModel.selectedLeaveType = type
                                    }
                                }
                            )
                        }
                    }

                    // MARK: Duration
                    LeaveFieldLabel(text: "Duration")
                    DurationPicker(selected: $viewModel.selectedDuration)
                    if !viewModel.durationTimeLabel.isEmpty {
                        Text(viewModel.durationTimeLabel)
                            .font(.system(size: 12, weight: .medium, design: .monospaced))
                            .foregroundColor(.secondary)
                            .padding(.top, -12)
                    }

                    // MARK: Dates — stacked rows, no side-by-side overflow
                    LeaveFieldLabel(text: "Date")
                    VStack(spacing: 8) {
                        DatePickerRow(title: "From", date: $viewModel.startDate)
                        DatePickerRow(title: "To", date: $viewModel.endDate)
                    }
                    if let err = viewModel.dateRangeError {
                        Text(err)
                            .font(.caption)
                            .foregroundColor(.brandRed)
                            .padding(.top, -8)
                    }

                    // MARK: Reason
                    LeaveFieldLabel(text: "Reason")
                    LeaveTextArea(text: $viewModel.reason)

                    // MARK: Replacer toggle
                    ReplacerRow(isOn: $viewModel.hasReplacer)

                    // MARK: Approver
                    LeaveFieldLabel(text: "Approver")
                    ApproverDropdown(
                        selected: $viewModel.selectedApprover,
                        options: ["Seth SAY", "John DOE", "Jane SMITH"]
                    )

                    // MARK: Submit
                    SubmitButton(
                        isValid: viewModel.isFormValid,
                        isSubmitting: viewModel.isSubmitting
                    ) {
                        HapticManager.shared.triggerImpact(style: .medium)
                        viewModel.submitRequest()
                    }
                    .padding(.top, 4)
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }
        }
        .navigationTitle("Apply leave")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                }
            }
        }
        .alert("Submitted!", isPresented: $viewModel.didSubmitSuccessfully) {
            Button("OK", role: .cancel) {}
        }
    }
}

// MARK: - Field Label

struct LeaveFieldLabel: View {
    let text: String
    var body: some View {
        HStack(spacing: 3) {
            Text(text)
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
                .textCase(.uppercase)
                .tracking(0.5)
            Text("*")
                .foregroundColor(.brandRed)
                .font(.caption)
        }
    }
}



struct DurationPicker: View {
    @Binding var selected: String
    private let options = ["All day", "Morning", "Afternoon"]
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 0) {
            ForEach(options.indices, id: \.self) { i in
                let isSelected = selected == options[i]
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                        selected = options[i]
                    }
                } label: {
                    Text(options[i])
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .minimumScaleFactor(0.75)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(isSelected ? teal : Color.clear)
                        .foregroundColor(isSelected ? .white : .primary)
                }
                if i < options.count - 1 {
                    Divider()
                        .frame(height: 18)
                        .foregroundColor(Color.primary.opacity(0.1))
                }
            }
        }
        .background(colorScheme == .dark ? Color(.systemGray6) : .white)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(colorScheme == .dark
                    ? Color.white.opacity(0.07)
                    : Color.black.opacity(0.05), lineWidth: 1)
        )
    }
}

// MARK: - Date Picker Row (stacked, responsive)
//
//struct DatePickerRow: View {
//    let title: String
//    @Binding var date: Date
//    @Environment(\.colorScheme) var colorScheme
//
//    var body: some View {
//        HStack(spacing: 12) {
//            ZStack {
//                Circle()
//                    .fill(teal.opacity(0.10))
//                    .frame(width: 36, height: 36)
//                Image(systemName: "calendar")
//                    .font(.system(size: 14, weight: .semibold))
//                    .foregroundColor(teal)
//            }
//
//            Text(title)
//                .font(.system(.subheadline, design: .rounded))
//                .fontWeight(.semibold)
//                .foregroundColor(.primary)
//
//            Spacer(minLength: 0)
//
//            DatePicker("", selection: $date, in: Date()..., displayedComponents: .date)
//                .labelsHidden()
//                .tint(teal)
//                .fixedSize()
//        }
//        .padding(.horizontal, 14)
//        .padding(.vertical, 12)
//        .frame(maxWidth: .infinity)
//        .background(
//            RoundedRectangle(cornerRadius: 14, style: .continuous)
//                .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
//        )
//        .overlay(
//            RoundedRectangle(cornerRadius: 14, style: .continuous)
//                .stroke(colorScheme == .dark
//                    ? Color.white.opacity(0.07)
//                    : Color.black.opacity(0.05), lineWidth: 1)
//        )
//    }
//}

// MARK: - Text Area

struct LeaveTextArea: View {
    @Binding var text: String
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text("Describe your reason…")
                    .font(.system(.body, design: .rounded))
                    .foregroundColor(.secondary.opacity(0.5))
                    .padding(.top, 14)
                    .padding(.leading, 16)
            }
            TextEditor(text: $text)
                .font(.system(.body, design: .rounded))
                .frame(height: 110)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .scrollContentBackground(.hidden)
        }
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(colorScheme == .dark
                    ? Color.white.opacity(0.07)
                    : Color.black.opacity(0.05), lineWidth: 1)
        )
    }
}

// MARK: - Replacer Row

struct ReplacerRow: View {
    @Binding var isOn: Bool
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(teal.opacity(0.10))
                    .frame(width: 36, height: 36)
                Image(systemName: "person.2.fill")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(teal)
            }

            Text("Replacer")
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.semibold)
                .foregroundColor(.primary)

            Spacer()

            Toggle("", isOn: $isOn)
                .tint(teal)
                .labelsHidden()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(colorScheme == .dark
                    ? Color.white.opacity(0.07)
                    : Color.black.opacity(0.05), lineWidth: 1)
        )
    }
}

// MARK: - Approver Dropdown

struct ApproverDropdown: View {
    @Binding var selected: String
    let options: [String]
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        Menu {
            ForEach(options, id: \.self) { option in
                Button(option) { selected = option }
            }
        } label: {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(teal.opacity(0.10))
                        .frame(width: 36, height: 36)
                    Image(systemName: "person.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(teal)
                }

                Text(selected)
                    .font(.system(.subheadline, design: .rounded))
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)

                Spacer()

                Image(systemName: "chevron.up.chevron.down")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(colorScheme == .dark
                        ? Color.white.opacity(0.07)
                        : Color.black.opacity(0.05), lineWidth: 1)
            )
        }
    }
}


struct SubmitButton: View {
    let isValid: Bool
    let isSubmitting: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Group {
                if isSubmitting {
                    ProgressView().tint(.white)
                } else {
                    HStack(spacing: 8) {
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 14, weight: .bold))
                        Text("Submit request")
                            .font(.system(.headline, design: .rounded))
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.white)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isValid ? teal : teal.opacity(0.35))
            )
        }
        .disabled(!isValid || isSubmitting)
        .buttonStyle(SpringCardButtonStyle())
    }
}
