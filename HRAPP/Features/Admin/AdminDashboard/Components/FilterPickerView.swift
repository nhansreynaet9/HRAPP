import SwiftUI

struct FilterPickerView: View {
    @ObservedObject var viewModel: AdminDashboardViewModel

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(AdminDashboardViewModel.AttendanceFilter.allCases.enumerated()), id: \.element) { index, filter in
                let isSelected = viewModel.selectedFilter == filter
                let isLast = index == AdminDashboardViewModel.AttendanceFilter.allCases.count - 1

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                        viewModel.selectedFilter = filter
                        viewModel.applyFilter()
                    }
                } label: {
                    Text(filter.rawValue)
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(.primary)
                        .padding(.vertical, 12)
                        .frame(maxWidth: .infinity)
                        .background(isSelected ? Color(.systemGray5).opacity(0.5) : Color.clear)
                }
                .buttonStyle(.plain)

                if !isLast {
                    Divider().frame(height: 20)
                }
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color(.systemGray4), lineWidth: 1.5)
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
