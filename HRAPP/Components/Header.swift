//
//  Header.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import SwiftUI

struct WorkspaceHeader<RightContent: View>: View {
    let title: String
    let subtitle: String?
    let rightContent: () -> RightContent
    
    @Environment(\.colorScheme) var colorScheme

    init(
        title: String,
        subtitle: String? = nil,
        @ViewBuilder rightContent: @escaping () -> RightContent
    ) {
        self.title = title
        self.subtitle = subtitle
        self.rightContent = rightContent
    }

    var body: some View {
        VStack(spacing: 0) {
       
            Color.clear
                .frame(height: safeAreaTopWindowHeight)
            
            HStack(alignment: .center) {
   
                VStack(alignment: .leading, spacing: 2) {
                    if let subtitle = subtitle {
                        Text(subtitle.uppercased())
                            .font(.system(size: 10, weight: .bold, design: .rounded))
                            .foregroundColor(.secondary.opacity(0.8))
                            .tracking(1.0)
                    }
                    
                    Text(title)
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                }
                
                Spacer()
    
                HStack(spacing: 12) {
                    rightContent()
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)
            .padding(.top, 8)
        }

        .background(
            Rectangle()
                .fill(colorScheme == .dark ? Color(.systemBackground).opacity(0.75) : Color.white.opacity(0.8))
                .background(.ultraThinMaterial)
        )

        .overlay(
            VStack {
                Spacer()
                Rectangle()
                    .fill(colorScheme == .dark ? Color.white.opacity(0.08) : Color.black.opacity(0.05))
                    .frame(height: 1)
            }
        )
 
        .ignoresSafeArea(edges: .top)
    }
 
    private var safeAreaTopWindowHeight: CGFloat {
        let scenes = UIApplication.shared.connectedScenes
        let windowScene = scenes.first as? UIWindowScene
        return windowScene?.windows.first?.safeAreaInsets.top ?? 47
    }
}
struct HeaderActionButton: View {
    let icon: String
    var badgeColor: Color? = nil
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Circle()
                .fill(colorScheme == .dark ? Color(.systemGray6) : Color(.systemGray6).opacity(0.6))
                .frame(width: 38, height: 38)
                .overlay(
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.tealPrimary)
                )
            
            if badgeColor != nil {
                Circle()
                    .fill(badgeColor!)
                    .frame(width: 7, height: 7)
                    .padding(.trailing, 2)
                    .padding(.top, 2)
            }
        }
    }
}
