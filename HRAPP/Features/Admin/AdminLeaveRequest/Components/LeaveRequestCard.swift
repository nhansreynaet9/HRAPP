import SwiftUI

struct LeaveRequestCard: View {

    let request: LeaveRequest
    let onAction: (String) -> Void

    @State private var isExpanded = false
    @Environment(\.colorScheme) var colorScheme

    private var username: String {
        request.userId?.username ?? "Unknown"
    }

    private var email: String {
        request.userId?.email ?? ""
    }

    private var dateRange: String {
        request.dateRange ?? request.dates.first ?? "No Date"
    }

    var statusColor: Color {
        switch request.status.lowercased() {
        case "approved":
            return .green
        case "rejected":
            return .red
        default:
            return .orange
        }
    }

    var statusIcon: String {
        switch request.status.lowercased() {
        case "approved":
            return "checkmark.circle.fill"
        case "rejected":
            return "xmark.circle.fill"
        default:
            return "clock.fill"
        }
    }

    var body: some View {

        VStack(spacing: 0) {

          
            HStack(alignment: .top, spacing: 16) {

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                statusColor,
                                statusColor.opacity(0.6)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 58,height: 58)
                    .overlay(
                        Text(String(username.prefix(1)))
                            .font(.headline.bold())
                            .foregroundColor(.white)
                    )

                VStack(alignment: .leading, spacing: 10) {

                    HStack(alignment: .top) {

                        VStack(alignment: .leading, spacing: 4) {

                            Text(username)
                                .font(
                                    .system(
                                        size: 18,
                                        weight: .bold,
                                        design: .rounded
                                    )
                                )

                            Text(email)
                                .font(.caption)
                                .foregroundColor(.secondary)

                        }

                        Spacer()

                        statusBadge
                    }

                    HStack(spacing: 6){

                        Image(systemName: "calendar")

                        Text(dateRange)

                    }
                    .font(.caption)
                    .foregroundColor(.secondary)

                }

            }
            .padding(22)

            divider

            Button {

                withAnimation(.spring()) {

                    isExpanded.toggle()

                }

            } label: {

                VStack(alignment: .leading, spacing: 12){

                    HStack{

                        Text("REASON")
                            .font(
                                .system(
                                    size: 12,
                                    weight: .bold,
                                    design: .rounded
                                )
                            )
                            .foregroundColor(.secondary)

                        Spacer()

                        Image(
                            systemName:
                                isExpanded
                            ? "chevron.up"
                            : "chevron.down"
                        )

                    }

                    Text(request.reason)

                        .font(
                            .system(
                                .body,
                                design: .rounded
                            )
                        )

                        .lineLimit(
                            isExpanded
                            ? nil
                            : 2
                        )

                }
                .padding(22)

            }
            .buttonStyle(.plain)

            if request.status.lowercased() == "pending" {

                divider

                HStack(spacing: 14){

                    actionButton(
                        title: "Reject",
                        icon: "xmark",
                        color: .red
                    ){
                        onAction("rejected")
                    }

                    actionButton(
                        title: "Approve",
                        icon: "checkmark",
                        color: .tealPrimary
                    ){
                        onAction("approved")
                    }

                }
                .padding(22)

            }

        }

        .background(
            colorScheme == .dark
            ? Color(.systemGray6).opacity(0.45)
            : Color.white
        )

        .clipShape(
            RoundedRectangle(
                cornerRadius: 28,
                style: .continuous
            )
        )

        .overlay(

            RoundedRectangle(
                cornerRadius: 28,
                style: .continuous
            )
            .stroke(
                colorScheme == .dark
                ? Color.white.opacity(0.08)
                : Color.black.opacity(0.04),

                lineWidth: 1
            )

        )

        .shadow(
            color:
                colorScheme == .dark
                ? .black.opacity(0.28)
                : .black.opacity(0.04),

            radius: 18,

            x: 0,

            y: 12
        )

    }

    

    var divider: some View {

        Divider()

            .background(
                colorScheme == .dark
                ? Color.white.opacity(0.08)
                : Color.black.opacity(0.04)
            )

    }

    var statusBadge: some View {

        Label(
            request.status.capitalized,
            systemImage: statusIcon
        )

        .font(.caption2.bold())

        .padding(.horizontal,12)

        .padding(.vertical,7)

        .background(
            statusColor.opacity(0.12)
        )

        .foregroundColor(statusColor)

        .clipShape(Capsule())

    }

    func actionButton(
        title: String,
        icon: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {

        Button(action: action){

            HStack{

                Image(systemName: icon)

                Text(title)

            }

            .font(
                .system(
                    size: 15,
                    weight: .bold,
                    design: .rounded
                )
            )

            .foregroundColor(.white)

            .frame(maxWidth: .infinity)

            .padding(.vertical,14)

            .background(color)

            .clipShape(
                RoundedRectangle(
                    cornerRadius: 16,
                    style: .continuous
                )
            )

        }

    }

}
