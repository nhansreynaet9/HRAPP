//
//  PunchButton.swift
//  test
//
//  Created by Sreynaet.NHAN on 22/5/26.
//

import SwiftUI

struct PunchButton: View {
    let title: String
    let icon: String
    let color: Color
    let isLoading: Bool
    let action: () -> Void
    
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(1.2)
                } else {
                    Image(systemName: icon)
                        .font(.system(size: 28, weight: .medium))
                }
                
                Text(title)
                    .font(.system(.body, design: .rounded))
                    .fontWeight(.bold)
                    .tracking(0.5)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 110)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(color.gradient)
            )
            // Elegant dimensional shadow
            .shadow(color: color.opacity(colorScheme == .dark ? 0.4 : 0.25), radius: 12, x: 0, y: 6)
        }
        .disabled(isLoading)
        .buttonStyle(PunchButtonStyle()) // Custom style handles scale animation below
    }
}


struct PunchButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}
