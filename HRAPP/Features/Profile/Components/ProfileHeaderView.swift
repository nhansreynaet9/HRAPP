//
//  ProfileHeaderView.swift
//

import SwiftUI

private let teal    = Color(red: 0.06, green: 0.43, blue: 0.34)
private let tealMid = Color(red: 0.11, green: 0.62, blue: 0.46)

struct ProfileHeaderView: View {
    let username: String
    let role: String
    let avatar: String?
    var onCameraTap: () -> Void
    var onCoverTap: (() -> Void)? = nil
    
    @Environment(\.colorScheme) private var colorScheme
    
    private var pageBg: Color {
        colorScheme == .dark
        ? Color(.systemBackground)
        : Color(red: 0.88, green: 0.96, blue: 0.93)
    }
    
    private var initials: String {
        let parts = username.split(separator: " ")
        if parts.count >= 2 {
            return "\(parts[0].prefix(1))\(parts[1].prefix(1))".uppercased()
        }
        return username.prefix(2).uppercased()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            
             
            ZStack(alignment: .topTrailing) {
                Image("img_chipmongcover")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 150)
                    .clipped()
                    .overlay(Color.black.opacity(0.15))
                    .clipShape(WaveBottomShape(waveHeight: 14))
                
                // Cover camera button — top right
                Button(action: { onCoverTap?() }) {
                    ZStack {
                        Circle()
                            .fill(Color.black.opacity(0.28))
                            .frame(width: 32, height: 32)
                        Image(systemName: "camera.fill")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
                .padding(15)
            }
            .frame(height: 130)
           
            
   
            HStack(alignment: .bottom, spacing: 14) {
                
                ZStack(alignment: .bottomTrailing) {
                    Circle()
                        .fill(teal)
                        .frame(width: 80, height: 80)
                        .overlay(
                            Text(initials)
                                .font(.system(size: 26, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        )
                        .overlay(
                            Circle().stroke(pageBg, lineWidth: 4)
                        )
                    
                    Button(action: onCameraTap) {
                        ZStack {
                            Circle()
                                .fill(colorScheme == .dark ? Color(.systemGray5) : .white)
                                .frame(width: 26, height: 26)
                                .overlay(
                                    Circle().stroke(
                                        colorScheme == .dark
                                        ? Color.white.opacity(0.08)
                                        : Color.black.opacity(0.06),
                                        lineWidth: 1
                                    )
                                )
                            Image(systemName: "camera.fill")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(teal)
                        }
                    }
                }
                .offset(y: -40)
                .padding(.bottom, -40)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text(username)
                        .font(.system(.headline, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                    
                    Text(role)
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundColor(teal)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 3)
                        .background(teal.opacity(0.10))
                        .clipShape(Capsule())
                }
         
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 0)
            .padding(.bottom, 8)
            .ignoresSafeArea()
        }
    }
}


struct WaveBottomShape: Shape {
    var waveHeight: CGFloat = 14

    func path(in rect: CGRect) -> Path {
        var path = Path()

        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - waveHeight))

    
        path.addCurve(
            to: CGPoint(x: rect.minX, y: rect.maxY - waveHeight),
            control1: CGPoint(x: rect.width * 0.65, y: rect.maxY + waveHeight),
            control2: CGPoint(x: rect.width * 0.35, y: rect.maxY - waveHeight * 2.8)
        )

        path.closeSubpath()
        return path
    }
}
