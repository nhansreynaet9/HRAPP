import SwiftUI

struct LeaveRequestCard: View {
    let request: LeaveRequest
    let onAction: (String) -> Void

    @State private var isExpanded = false
    @Environment(\.colorScheme) var colorScheme

    private var username: String { request.userId?.username ?? "Unknown" }
    private var email: String { request.userId?.email ?? "" }
    private var dateRange: String { request.dateRange ?? request.dates.first ?? "No Date" }

    var statusColor: Color {
        switch request.status.lowercased() {
        case "approved": return .brandGreen
        case "rejected": return .brandRed
        default:         return .orange
        }
    }

    var statusIcon: String {
        switch request.status.lowercased() {
        case "approved": return "checkmark.circle.fill"
        case "rejected": return "xmark.circle.fill"
        default:         return "clock.fill"
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // MARK: - Top Row
            HStack(alignment: .center, spacing: 12) {
                // Avatar
                ZStack {
                    Circle()
                        .fill(statusColor.opacity(0.12))
                        .frame(width: 46, height: 46)
                    Text(String(username.prefix(1).uppercased()))
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(statusColor)
                }

                // Name + email
                VStack(alignment: .leading, spacing: 2) {
                    Text(username)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    Text(email)
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }

                Spacer()

                // Status badge
                Label(request.status.capitalized, systemImage: statusIcon)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(statusColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(statusColor.opacity(0.10))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)

            rowDivider

            // MARK: - Date Row
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.secondary)
                Text(dateRange)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 11)

            rowDivider

            // MARK: - Reason
            Button {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                    isExpanded.toggle()
                }
            } label: {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Reason")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.secondary)
                        Spacer()
                        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.secondary)
                    }
                    Text(request.reason)
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(.primary)
                        .lineLimit(isExpanded ? nil : 2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .buttonStyle(.plain)

            // MARK: - Actions
            if request.status.lowercased() == "pending" {
                rowDivider

                HStack(spacing: 10) {
                    actionButton(title: "Reject",  icon: "xmark",     color: .brandRed)   { onAction("rejected") }
                    actionButton(title: "Approve", icon: "checkmark", color: .brandGreen) { onAction("approved") }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(.separator).opacity(0.4), lineWidth: 0.5)
        )
    }

    // MARK: - Divider
    private var rowDivider: some View {
        Divider()
            .opacity(0.5)
            .padding(.horizontal, 16)
    }

    // MARK: - Action Button
    private func actionButton(
        title: String,
        icon: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 5) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .bold))
                Text(title)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
            }
            .foregroundColor(color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 11)
            .background(color.opacity(0.10))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(color.opacity(0.20), lineWidth: 0.5)
            )
        }
    }
}
