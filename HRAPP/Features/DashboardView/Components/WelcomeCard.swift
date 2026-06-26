import SwiftUI

struct WelcomeCard: View {
    let attendanceRate: String

    var body: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [.brandGreen, Color(red: 0.06, green: 0.40, blue: 0.26)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            // Decorative circles
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 160)
                .offset(x: 55, y: -55)

            Circle()
                .fill(Color.white.opacity(0.05))
                .frame(width: 90)
                .offset(x: 20, y: 60)

            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.white.opacity(0.4))
                        .frame(width: 8, height: 8)
                    Text("Live Status")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white.opacity(0.75))
                        .tracking(1)
                        .textCase(.uppercase)
                }

                Text("Welcome Back 👋")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text("Your attendance is looking great this week.")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.white.opacity(0.75))
                    .lineLimit(2)

                Spacer()

                HStack(spacing: 0) {
                    HStack(spacing: 6) {
                        Image(systemName: "chart.line.uptrend.xyaxis")
                            .font(.system(size: 13, weight: .bold))
                        Text("\(attendanceRate) this month")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.18))
                    .clipShape(Capsule())

                    Spacer()

                    Image(systemName: "sparkles")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }
            }
            .padding(24)
        }
        .frame(height: 200)
        .shadow(color: Color.brandGreen.opacity(0.35), radius: 20, x: 0, y: 10)
    }
}
