import SwiftUI

struct AdminDashboardView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @StateObject private var viewModel = AdminDashboardViewModel()
    @State private var selectedTab: UserListSection.StatusTab = .all
    @State private var showNotifications = false

    private var formattedDate: String {
        let f = DateFormatter()
        f.dateFormat = "EEEE, MMM d"
        return f.string(from: Date())
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Inline header card
                        headerCard

                        SummaryBannerView(viewModel: viewModel)
                        FilterPickerView(viewModel: viewModel)
//                        StatCardGridView(viewModel: viewModel)
//                        TodayActivitySection(viewModel: viewModel)
                        UserListSection(viewModel: viewModel, selectedTab: $selectedTab)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 48)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                viewModel.load()
            }
            .overlay {
                if viewModel.isLoading {
                    ZStack {
                        Color.black.opacity(0.03).ignoresSafeArea()
                        ProgressView().tint(.brandGreen).scaleEffect(1.2)
                    }
                }
            }
        }
    }

    // MARK: - Header Card
    private var headerCard: some View {
        HStack(spacing: 12) {
            // Avatar
            ZStack {
                Circle()
                    .fill(Color.brandGreen.opacity(0.15))
                    .frame(width: 44, height: 44)
                Text("A")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.brandGreen)
            }

            // Title + date
            VStack(alignment: .leading, spacing: 2) {
                Text("Admin Dashboard")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.primary)
                HStack(spacing: 4) {
                    Image(systemName: "calendar")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.secondary)
                    Text(formattedDate)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // Notification bell
            Button(action: { showNotifications.toggle() }) {
                ZStack(alignment: .topTrailing) {
                    ZStack {
                        Circle()
                            .fill(Color(.secondarySystemGroupedBackground))
                            .frame(width: 38, height: 38)
                            .overlay(
                                Circle().stroke(Color(.separator).opacity(0.3), lineWidth: 0.5)
                            )
                        Image(systemName: "bell.fill")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.primary)
                    }
                    // Badge
                    Circle()
                        .fill(Color.brandRed)
                        .frame(width: 8, height: 8)
                        .offset(x: 1, y: -1)
                }
            }

            // Logout
            Button(action: { coordinator.logout() }) {
                ZStack {
                    Circle()
                        .fill(Color(.secondarySystemGroupedBackground))
                        .frame(width: 38, height: 38)
                        .overlay(
                            Circle().stroke(Color(.separator).opacity(0.3), lineWidth: 0.5)
                        )
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.brandRed)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(.separator).opacity(0.3), lineWidth: 0.5)
        )
    }
}

#Preview {
    AdminDashboardView().environmentObject(AppCoordinator())
}
