import SwiftUI

struct AdminDashboardView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @StateObject private var viewModel = AdminDashboardViewModel()
    @State private var animateIn = false
    @State private var selectedTab: UserListSection.StatusTab = .all

    private var formattedDate: String {
        let f = DateFormatter()
        f.dateFormat = "EEEE, MMM d"
        return f.string(from: Date())
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.brandGreenLight.ignoresSafeArea()
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        SummaryBannerView(viewModel: viewModel)
                        FilterPickerView(viewModel: viewModel)
                        StatCardGridView(viewModel: viewModel)
                        TodayActivitySection(viewModel: viewModel)
                        UserListSection(viewModel: viewModel, selectedTab: $selectedTab)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    .padding(.bottom, 48)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    VStack(alignment: .leading, spacing: 1) {
                        Text("Admin Dashboard")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.primary)
                        Text(formattedDate)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.secondary)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 10) {
                        // Admin avatar
                        ZStack {
                            Circle()
                                .fill(Color.brandGreen.opacity(0.15))
                                .frame(width: 32, height: 32)
                            Text("A")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(.brandGreen)
                        }

                        // Logout
                        Button(action: { coordinator.logout() }) {
                            HStack(spacing: 4) {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .font(.system(size: 13, weight: .medium))
                                Text("Logout")
                                    .font(.system(size: 13, weight: .medium))
                            }
                            .foregroundColor(.brandRed)
                        }
                    }
                }
            }
            .onAppear {
                viewModel.load()
                withAnimation(.spring(response: 0.6, dampingFraction: 0.85)) { animateIn = true }
            }
            .overlay {
                if viewModel.isLoading {
                    Color.black.opacity(0.03).ignoresSafeArea()
                    ProgressView().tint(.brandGreen).scaleEffect(1.2)
                }
            }
        }
    }
}

#Preview {
    AdminDashboardView().environmentObject(AppCoordinator())
}
