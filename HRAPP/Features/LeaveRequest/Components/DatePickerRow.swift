import SwiftUI

private let teal = Color(red: 0.06, green: 0.43, blue: 0.34)

struct DatePickerRow: View {
    let title: String
    @Binding var date: Date
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(teal.opacity(0.10))
                    .frame(width: 36, height: 36)
                Image(systemName: "calendar")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(teal)
            }

            Text(title)
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.semibold)
                .foregroundColor(.primary)

            Spacer(minLength: 0)

            DatePicker("", selection: $date, in: Date()..., displayedComponents: .date)
                .labelsHidden()
                .tint(teal)
                .fixedSize()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(colorScheme == .dark ? Color(.systemGray6) : Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(colorScheme == .dark
                    ? Color.white.opacity(0.07)
                    : Color.black.opacity(0.05), lineWidth: 1)
        )
    }
}
