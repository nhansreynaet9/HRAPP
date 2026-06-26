//
//  AttendanceHistoryView.swift
//  test
//

import SwiftUI

struct AttendanceHistoryView: View {

    @StateObject private var viewModel = AttendanceHistoryViewModel()
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color(.systemBackground) : Color.brandGreenLight)
                .ignoresSafeArea()

            if viewModel.isLoading {
                ProgressView()
            } else if viewModel.records.isEmpty {
                emptyState
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        summaryBar
                            .padding(.horizontal, 16)
                            .padding(.vertical, 16)

                        VStack(spacing: 1) {
                            ForEach(viewModel.records) { record in
                                AttendanceHistoryRow(record: record)
                            }
                        }
                        .background(colorScheme == .dark ? Color(.systemGray6) : .white)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .padding(.horizontal, 16)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .navigationTitle("Attendance")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { viewModel.load() }
    }

    private var summaryBar: some View {
        HStack(spacing: 12) {
            SummaryBadge(
                title: "Total",
                value: "\(viewModel.records.count)",
                color: .brandGreen
            )
            SummaryBadge(
                title: "Present",
                value: "\(viewModel.records.filter { $0.status.lowercased() == "present" }.count)",
                color: .brandGreen
            )
            SummaryBadge(
                title: "Late",
                value: "\(viewModel.records.filter { $0.status.lowercased() == "late" }.count)",
                color: .brandRed
            )
            SummaryBadge(
                title: "Absent",
                value: "\(viewModel.records.filter { $0.status.lowercased() == "absent" }.count)",
                color: .secondary
            )
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "calendar.badge.clock")
                .font(.system(size: 40))
                .foregroundColor(Color.brandGreen.opacity(0.6))
            Text("No attendance records")
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
        }
    }
}

// MARK: - Row

struct AttendanceHistoryRow: View {
    let record: AttendanceRecord
    @Environment(\.colorScheme) var colorScheme

    var statusColor: Color {
        switch record.status.lowercased() {
        case "present": return .brandGreen
        case "late":    return .brandRed
        default:        return .secondary
        }
    }

    var body: some View {
        HStack(spacing: 14) {
            Circle()
                .fill(statusColor)
                .frame(width: 10, height: 10)

            VStack(alignment: .leading, spacing: 4) {
                Text(record.punchInTime.formattedAttendanceDate())
                    .font(.system(.subheadline, design: .rounded))
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)

                HStack(spacing: 12) {
                    Label(record.punchInTime.formattedAttendanceTime(), systemImage: "arrow.down.circle")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.secondary)

                    if let punchOut = record.punchOutTime {
                        Label(punchOut.formattedAttendanceTime(), systemImage: "arrow.up.circle")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(.secondary)
                    } else {
                        Text("No punch out")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(.brandRed)
                    }
                }
            }

            Spacer()

            Text(record.status.capitalized)
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(statusColor.opacity(0.12))
                .foregroundColor(statusColor)
                .clipShape(Capsule())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(colorScheme == .dark ? Color(.systemGray6) : .white)

        Divider().padding(.leading, 40)
    }
}

// MARK: - Summary Badge

struct SummaryBadge: View {
    let title: String
    let value: String
    let color: Color
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(color)
            Text(title)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(colorScheme == .dark ? Color(.systemGray6) : .white)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
    }
}
