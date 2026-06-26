//
//  Untitled.swift
//  test
//
//  Created by Sreynaet.NHAN on 23/6/26.
//
import SwiftUI

struct HomeGreetingView: View {
    let onBellTap: () -> Void
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text("Hello, Sreynaet")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(colorScheme == .dark ? .primary : Color(red: 0.12, green: 0.12, blue: 0.12))
                    Text("👋").font(.system(size: 20))
                }
                Text("90026192")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(.secondary)
            }
            Spacer()
            ZStack(alignment: .topTrailing) {
                Button(action: onBellTap) {
                    Circle()
                        .fill(Color.brandGreen)
                        .frame(width: 44, height: 44)
                        .overlay(
                            Image(systemName: "bell.fill")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                        )
                }
                Circle()
                    .fill(Color.brandRed)
                    .frame(width: 10, height: 10)
                    .offset(x: 2, y: -2)
            }
        }
    }
}
