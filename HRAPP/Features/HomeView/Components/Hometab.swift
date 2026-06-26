//
//  HomeTab.swift
//  test
//

import SwiftUI

// MARK: - Punch Time Cell

struct PunchTimeCell: View {
    let icon: String
    let time: String
    let label: String
    let labelColor: Color
    let iconColor: Color
    let alignment: HorizontalAlignment

    var body: some View {
        VStack(alignment: alignment, spacing: 6) {
            HStack(spacing: 6) {
                if alignment == .trailing {
                    Text(time)
                        .font(.system(size: 16, weight: .semibold, design: .monospaced))
                        .foregroundColor(.secondary)
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(iconColor)
                } else {
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(iconColor)
                    Text(time)
                        .font(.system(size: 16, weight: .semibold, design: .monospaced))
                        .foregroundColor(.primary)
                }
            }
            Text(label)
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundColor(labelColor)
        }
    }
}

// MARK: - Feature Grid

struct HomeFeatureGrid: View {
    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        VStack(spacing: 12) {
            ForEach(viewModel.features.indices, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(viewModel.features[row]) { item in
                        FeatureGridCell(item: item)
                    }
                }
            }
        }
    }
}

struct FeatureGridCell: View {
    let item: HomeFeatureItem
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationLink(destination: HomeRouter.view(for: item.destination)) {
            VStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.brandGreenLight)
                        .frame(width: 52, height: 52)
                    Image(systemName: item.icon)
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(Color.brandGreen)
                }
                Text(item.title)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(colorScheme == .dark ? Color(.systemGray6) : .white)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .black.opacity(colorScheme == .dark ? 0.15 : 0.04), radius: 6, x: 0, y: 3)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Quick Actions

struct HomeQuickActions: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                QuickActionPill(icon: "door.right.hand.open",   title: "Apply Leave",     destination: LeaveView())
                QuickActionPill(icon: "hand.point.up.left.fill", title: "Apply Miss Scan", destination: Text("Apply Miss Scan").navigationTitle("Apply Miss Scan"))
                QuickActionPill(icon: "clock.arrow.trianglehead.counterclockwise.rotate.90", title: "Overtime", destination: Text("Overtime").navigationTitle("Overtime"))
            }
            .padding(.horizontal, 16)
        }
    }
}

struct QuickActionPill<Destination: View>: View {
    let icon: String
    let title: String
    let destination: Destination
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationLink(destination: destination) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color.brandGreen)
                Text(title)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundColor(.primary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(colorScheme == .dark ? Color(.systemGray6) : .white)
            .clipShape(Capsule())
            .shadow(color: .black.opacity(colorScheme == .dark ? 0.15 : 0.05), radius: 6, x: 0, y: 3)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - News Section

struct HomeNewsSection: View {
    @ObservedObject var viewModel: HomeViewModel
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 0) {
                ForEach(viewModel.newsTabs.indices, id: \.self) { i in
                    Button { viewModel.selectNewsTab(i) } label: {
                        HStack(spacing: 6) {
                            Image(systemName: i == 0 ? "newspaper.fill" : i == 1 ? "newspaper" : "megaphone.fill")
                                .font(.system(size: 12, weight: .semibold))
                            Text(viewModel.newsTabs[i])
                                .font(.system(size: 14, weight: .semibold, design: .rounded))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(viewModel.selectedNewsTab == i ? Color.brandGreen : Color.clear)
                        .foregroundColor(viewModel.selectedNewsTab == i ? .white : .secondary)
                        .clipShape(Capsule())
                    }
                    if i < viewModel.newsTabs.count - 1 && viewModel.selectedNewsTab != i && viewModel.selectedNewsTab != i + 1 {
                        Divider().frame(height: 16)
                    }
                }
            }
            .padding(4)
            .background(colorScheme == .dark ? Color(.systemGray5) : .white)
            .clipShape(Capsule())
            .padding(.horizontal, 16)

            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color.brandGreen.opacity(0.12))
                .frame(height: 80)
                .overlay(
                    Text("CHIP MONG APP STORE — NOW LIVE")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(Color.brandGreen)
                        .padding(.horizontal, 16)
                )
                .padding(.horizontal, 16)
        }
    }
}
