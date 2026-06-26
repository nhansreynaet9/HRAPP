import SwiftUI
struct LoginSubmitButton: View {
    let isLoading: Bool
    let isLogin: Bool
    let isDisabled: Bool
    let action: () -> Void
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        Button(action: {
            HapticManager.shared.triggerImpact(style: .medium)
            action()
        }) {
            HStack(spacing: 12) {
                if isLoading {
                    ProgressView().tint(.white)
                } else {
                    Text(isLogin ? "Sign In" : "Get Started")
                        .font(.system(.headline, design: .rounded))
                        .fontWeight(.bold)
                }
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(
                isDisabled
                    ? Color.brandGreen.opacity(0.45)
                    : Color.brandGreen
            )
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .shadow(
                color: Color.brandGreen.opacity(colorScheme == .dark ? 0.35 : 0.22),
                radius: 12, x: 0, y: 6
            )
        }
        .disabled(isDisabled)
        .padding(.horizontal, 24)
    }
}
