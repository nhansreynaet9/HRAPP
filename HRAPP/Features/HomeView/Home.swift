import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack(alignment: .top) {
            background
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    HomeGreetingView(onBellTap: {
                        HapticManager.shared.triggerImpact(style: .light)
                    })
                    .padding(.horizontal, 20)
                    .padding(.top, 60)
                    .padding(.bottom, 20)

                    NavigationLink(destination: AttendanceHistoryView()) {
                        HomeAttendanceCard(viewModel: viewModel)
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)

                    HomeFeatureGrid(viewModel: viewModel)
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)

                    HomeQuickActions()
                        .padding(.bottom, 24)

                    HomeNewsSection(viewModel: viewModel)
                        .padding(.bottom, 40)
                }
            }
        }
        .navigationBarHidden(true)
        .task {
            viewModel.loadAttendanceOnce() // safe: view is ready, token is loaded
        }
    }

    private var background: some View {
        (colorScheme == .dark ? Color(.systemBackground) : Color.brandGreenLight)
            .ignoresSafeArea()
    }
}
