//import SwiftUI
//
//struct StatCardGridView: View {
//    @ObservedObject var viewModel: AdminDashboardViewModel
//
//    var body: some View {
//        LazyVGrid(
//            columns: [
//                GridItem(.flexible(), spacing: 12),
//                GridItem(.flexible(), spacing: 12)
//            ],
//            spacing: 12
//        ) {
//            AdminStatCard(
//                title: "Present",
//                value: "\(viewModel.totalPresent)",
//                icon: "checkmark.circle.fill",
//                color: .brandGreen
//            )
//            AdminStatCard(
//                title: "Absent",
//                value: "\(viewModel.totalAbsent)",
//                icon: "xmark.circle.fill",
//                color: .brandRed
//            )
//            AdminStatCard(
//                title: "Late",
//                value: "\(viewModel.totalLate)",
//                icon: "clock.fill",
//                color: .orange
//            )
//            AdminStatCard(
//                title: "Total",
//                value: "\(viewModel.totalUsers)",
//                icon: "person.2.fill",
//                color: .purple
//            )
//        }
//        .padding(.horizontal, 16)
//    }
//}
