//
//  SplashScreen.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 25/6/26.
//

import SwiftUI

struct SplashView: View {

    @State private var logoOpacity: Double = 0
    @State private var logoScale: CGFloat = 0.7
    @State private var textOpacity: Double = 0
    @State private var textOffset: CGFloat = 20
    @State private var rippleScale1: CGFloat = 0.5
    @State private var rippleScale2: CGFloat = 0.5
    @State private var rippleScale3: CGFloat = 0.5
    @State private var rippleScale4: CGFloat = 0.5
    @State private var rippleOpacity1: Double = 0
    @State private var rippleOpacity2: Double = 0
    @State private var rippleOpacity3: Double = 0
    @State private var rippleOpacity4: Double = 0
    @State private var loaderOpacity: Double = 0
    @State private var loaderWidth: CGFloat = 0

    var body: some View {
        ZStack {
            Color.brandGreenLight.ignoresSafeArea()

            rippleRing(size: 120, scale: rippleScale1, opacity: rippleOpacity1)
            rippleRing(size: 220, scale: rippleScale2, opacity: rippleOpacity2)
            rippleRing(size: 340, scale: rippleScale3, opacity: rippleOpacity3)
            rippleRing(size: 480, scale: rippleScale4, opacity: rippleOpacity4)

            VStack {
                Spacer()

                // Logo — appears first, big
                Image("AppLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 320, height: 160)
                    .opacity(logoOpacity)
                    .scaleEffect(logoScale)

                // Text — fades up after logo settles
                VStack(spacing: 0) {
                    Rectangle()
                        .fill(Color.brandGreen.opacity(0.4))
                        .frame(width: 32, height: 1)
                        .padding(.bottom, 10)

                    Text("HUMAN RESOURCE PLATFORM")
                        .font(.custom("CormorantGaramond-Regular", size: 11))
                        .foregroundColor(.brandGreen.opacity(0.7))
                        .kerning(3)
                }
                .opacity(textOpacity)
                .offset(y: textOffset)
                .padding(.top, 16)

                Spacer()

                // Loader
                VStack(spacing: 12) {
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.brandGreen.opacity(0.15))
                            .frame(width: 100, height: 1.5)

                        Capsule()
                            .fill(Color.brandGreen.opacity(0.9))
                            .frame(width: loaderWidth, height: 1.5)
                    }

                    Text("v2.4.1")
                        .font(.system(size: 10, weight: .regular))
                        .foregroundColor(.brandGreen.opacity(0.28))
                        .kerning(1.5)
                }
                .opacity(loaderOpacity)
                .padding(.bottom, 48)
            }
        }
        .onAppear {
            startAnimations()
        }
    }

    @ViewBuilder
    private func rippleRing(size: CGFloat, scale: CGFloat, opacity: Double) -> some View {
        Circle()
            .stroke(Color.brandGreen.opacity(0.15), lineWidth: 1)
            .frame(width: size, height: size)
            .scaleEffect(scale)
            .opacity(opacity)
    }

    private func startAnimations() {
        // Step 1 — Logo pops in big
        withAnimation(.spring(response: 0.7, dampingFraction: 0.6).delay(0.1)) {
            logoOpacity = 1
            logoScale = 1
        }

        // Step 2 — Text fades up after logo settles
        withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.8)) {
            textOpacity = 1
            textOffset = 0
        }

        // Step 3 — Loader appears
        withAnimation(.easeIn(duration: 0.4).delay(1.1)) {
            loaderOpacity = 1
        }

        animateLoader()

        // Ripples
        animateRipple(delay: 0.0, scale: $rippleScale1, opacity: $rippleOpacity1)
        animateRipple(delay: 0.7, scale: $rippleScale2, opacity: $rippleOpacity2)
        animateRipple(delay: 1.4, scale: $rippleScale3, opacity: $rippleOpacity3)
        animateRipple(delay: 2.1, scale: $rippleScale4, opacity: $rippleOpacity4)
    }

    private func animateLoader() {
        loaderWidth = 0
        withAnimation(.easeInOut(duration: 1.8)) {
            loaderWidth = 100
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation(.easeOut(duration: 0.2)) {
                loaderWidth = 0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                animateLoader()
            }
        }
    }

    private func animateRipple(delay: Double, scale: Binding<CGFloat>, opacity: Binding<Double>) {
        scale.wrappedValue = 0.5
        opacity.wrappedValue = 0

        withAnimation(.easeOut(duration: 3.2).delay(delay)) {
            scale.wrappedValue = 1.15
            opacity.wrappedValue = 0
        }
        withAnimation(.easeIn(duration: 0.4).delay(delay)) {
            opacity.wrappedValue = 1
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + delay + 3.2) {
            animateRipple(delay: 0, scale: scale, opacity: opacity)
        }
    }
}
