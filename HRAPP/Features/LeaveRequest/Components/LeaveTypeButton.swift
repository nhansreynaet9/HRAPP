import SwiftUI
private let teal = Color(red: 0.06, green: 0.43, blue: 0.34)
struct LeaveTypeButton: View {
    let type: LeaveType
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.colorScheme) var colorScheme

    private var config: (icon: String, description: String) {
        switch type {
        case .annual:  return ("calendar.badge.clock",   "Paid leave")
        case .sick:    return ("heart.text.square.fill", "Medical recovery")
        case .casual:  return ("person.fill.badge.plus", "Personal time")
        case .other:   return ("ellipsis.circle.fill",   "Special conditions")
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 10) {
                ZStack {
                    Circle()
                        .fill(isSelected
                            ? Color.white.opacity(0.18)
                            : teal.opacity(0.10))
                        .frame(width: 34, height: 34)
                    Image(systemName: config.icon)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(isSelected ? .white : teal)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(type.rawValue.capitalized)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(isSelected ? .white : .primary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    Text(config.description)
                        .font(.system(size: 11, design: .rounded))
                        .fontWeight(.medium)
                        .foregroundColor(isSelected
                            ? .white.opacity(0.75)
                            : .secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isSelected
                        ? AnyShapeStyle(teal)
                        : AnyShapeStyle(colorScheme == .dark
                            ? Color(.systemGray6)
                            : Color.white))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(
                        isSelected ? Color.clear
                            : (colorScheme == .dark
                                ? Color.white.opacity(0.07)
                                : Color.black.opacity(0.05)),
                        lineWidth: 1
                    )
            )
        }
        .buttonStyle(SpringCardButtonStyle())
    }
}


