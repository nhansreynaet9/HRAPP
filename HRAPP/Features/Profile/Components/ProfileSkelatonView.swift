//
//  ProfileSkelatonView.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 26/6/26.
//


import SwiftUI

struct ProfileSkeletonView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var shimmerPhase: CGFloat = -1

    var body: some View {
        VStack(spacing: 0) {

            // Cover skeleton
            Rectangle()
                .fill(skeletonColor)
                .frame(height: 150)
                .shimmer(phase: shimmerPhase)

            // Avatar + name skeleton
            HStack(alignment: .bottom, spacing: 14) {
                Circle()
                    .fill(skeletonColor)
                    .frame(width: 80, height: 80)
                    .shimmer(phase: shimmerPhase)
                    .offset(y: -30)

                VStack(alignment: .leading, spacing: 6) {
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(skeletonColor)
                        .frame(width: 120, height: 14)
                        .shimmer(phase: shimmerPhase)

                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(skeletonColor)
                        .frame(width: 70, height: 20)
                        .shimmer(phase: shimmerPhase)
                }
                .padding(.top, 8)

                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, -30)
            .padding(.bottom, 8)

            // Cards skeleton
            VStack(spacing: 16) {
                skeletonCard(rows: 3)
                skeletonCard(rows: 2)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
        }
        .onAppear {
            withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
                shimmerPhase = 1
            }
        }
    }

    private var skeletonColor: Color {
        colorScheme == .dark ? Color(.systemGray5) : Color(.systemGray5).opacity(0.5)
    }

    private func skeletonCard(rows: Int) -> some View {
        VStack(spacing: 0) {
            ForEach(0..<rows, id: \.self) { i in
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 9, style: .continuous)
                        .fill(skeletonColor)
                        .frame(width: 34, height: 34)
                        .shimmer(phase: shimmerPhase)

                    VStack(alignment: .leading, spacing: 5) {
                        RoundedRectangle(cornerRadius: 4, style: .continuous)
                            .fill(skeletonColor)
                            .frame(width: CGFloat.random(in: 100...160), height: 11)
                            .shimmer(phase: shimmerPhase)

                        RoundedRectangle(cornerRadius: 4, style: .continuous)
                            .fill(skeletonColor)
                            .frame(width: 70, height: 9)
                            .shimmer(phase: shimmerPhase)
                    }
                    Spacer()
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 12)

                if i < rows - 1 {
                    Rectangle()
                        .fill(Color.primary.opacity(0.05))
                        .frame(height: 0.5)
                        .padding(.leading, 60)
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.primary.opacity(0.05), lineWidth: 1)
        )
    }
}

// MARK: - Shimmer modifier

struct ShimmerModifier: ViewModifier {
    let phase: CGFloat

    func body(content: Content) -> some View {
        content.overlay(
            GeometryReader { geo in
                LinearGradient(
                    colors: [
                        Color.white.opacity(0),
                        Color.white.opacity(0.45),
                        Color.white.opacity(0)
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .frame(width: geo.size.width * 2)
                .offset(x: geo.size.width * phase)
            }
            .clipped()
        )
    }
}

extension View {
    func shimmer(phase: CGFloat) -> some View {
        modifier(ShimmerModifier(phase: phase))
    }
}
