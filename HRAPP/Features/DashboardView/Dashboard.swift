import SwiftUI

struct Dashboard: View {
    @StateObject private var viewModel = DashboardViewModel.make()
    @Environment(\.colorScheme) var colorScheme
    @State private var animateIn = false

    var body: some View {
        NavigationStack {
            ZStack {
                backgroundView
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {

                        HeaderSection()
                            .padding(.top, 8)
                            .opacity(animateIn ? 1 : 0)
                            .offset(y: animateIn ? 0 : -20)
                            .animation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.05), value: animateIn)

                        WelcomeCard(attendanceRate: "92%")
                            .opacity(animateIn ? 1 : 0)
                            .offset(y: animateIn ? 0 : 20)
                            .animation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.12), value: animateIn)

                        StatsGrid(
                            presentCount: viewModel.stats.present,
                            absentCount: viewModel.stats.absent,
                            lateCount: viewModel.stats.late,
                            totalRate: viewModel.stats.rate
                        )
                        .opacity(animateIn ? 1 : 0)
                        .offset(y: animateIn ? 0 : 20)
                        .animation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.20), value: animateIn)

                        AttendanceChartSection(
                            records: viewModel.recentRecords,
                            formatDate: viewModel.formattedDate(for:),
                            statusColor: viewModel.statusColor(for:)
                        )
                        .opacity(animateIn ? 1 : 0)
                        .offset(y: animateIn ? 0 : 20)
                        .animation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.28), value: animateIn)

                        RecentActivitySection(
                            records: viewModel.recentRecords,
                            formatDate: viewModel.formattedDate(for:),
                            statusColor: viewModel.statusColor(for:),
                            onViewAllPressed: {}
                        )
                        .opacity(animateIn ? 1 : 0)
                        .offset(y: animateIn ? 0 : 20)
                        .animation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.36), value: animateIn)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
            .onAppear { triggerEntranceAnimation() }
            .refreshable { await viewModel.refresh() }
        }
    }

    private var backgroundView: some View {
        Color.brandGreenLight
            .ignoresSafeArea()
    }

    private func triggerEntranceAnimation() {
        Task {
            await viewModel.load()
            withAnimation { animateIn = true }
        }
    }
}
