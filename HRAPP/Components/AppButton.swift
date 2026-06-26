import SwiftUI


enum AppButtonStyle {
    case punchIn
    case punchOut
    case primary(label: String, icon: String? = nil)
    case secondary(label: String, icon: String? = nil)
    case destructive(label: String, icon: String? = nil)
    case ghost(label: String, icon: String? = nil)
    
    var label: String {
        switch self {
        case .punchIn:               return "Punch In"
        case .punchOut:              return "Punch Out"
        case .primary(let l, _):     return l
        case .secondary(let l, _):   return l
        case .destructive(let l, _): return l
        case .ghost(let l, _):       return l
        }
    }
    
    var icon: String? {
        switch self {
        case .punchIn:               return "arrow.right.to.line.compact"
        case .punchOut:              return "arrow.left.to.line.compact"
        case .primary(_, let i):     return i
        case .secondary(_, let i):   return i
        case .destructive(_, let i): return i
        case .ghost(_, let i):       return i
        }
    }
    
        var color: Color {
            switch self {
            case .punchIn:     return .emeraldGreen
            case .punchOut:    return .sunsetOrange
            case .primary:     return .blue
            case .destructive: return .red
            case .secondary:   return Color(.secondarySystemGroupedBackground)
            case .ghost:       return .accentColor
            }
        }
    
        var foregroundColor: Color {
            switch self {
            case .secondary: return .primary
            case .ghost:     return .accentColor
            default:         return .white
            }
        }
    
        var isPunchAction: Bool {
            if case .punchIn = self { return true }
            if case .punchOut = self { return true }
            return false
        }
    }
    
    
    
    struct AppButton: View {
        let style: AppButtonStyle
        var isLoading: Bool = false
        var isFullWidth: Bool = true
        var height: CGFloat = 56
        let action: () -> Void
        
        var body: some View {
            Button {
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                action()
            } label: {
                HStack(spacing: 12) {
                    if isLoading {
                        ProgressView()
                               .tint(style.foregroundColor)
                            .scaleEffect(0.9)
                    } else if let icon = style.icon {
                        Image(systemName: icon)
                                                .font(.system(size: style.isPunchAction ? 18 : 15, weight: .bold))
                            .applyPunchAnimation(isActive: isLoading) // Backward-compatible animation call
                    }
                    
                                    Text(style.label)
                                        .font(.system(style.isPunchAction ? .headline : .body, design: .rounded))
                                        .fontWeight(.bold)
                                        .tracking(style.isPunchAction ? 0.5 : 0.2)
                }
                            .foregroundColor(style.foregroundColor)
                            .frame(maxWidth: isFullWidth ? .infinity : nil)
                            .frame(height: style.isPunchAction ? height + 4 : height)
                            .padding(.horizontal, isFullWidth ? 0 : 24)
                            .background(
                                RoundedRectangle(
                                    cornerRadius: style.isPunchAction ? 28 : 18,
                                    style: .continuous
                                )
                       .fill(resolvedBackground)
                                .overlay(
                                    RoundedRectangle(
                                        cornerRadius: style.isPunchAction ? 28 : 18,
                                        style: .continuous
                                    )
                                    .strokeBorder(
                                        style.foregroundColor == .primary ? Color(.separator) : .white.opacity(0.15),
                                        lineWidth: 1
                                    )
                                )
                            )
                            .shadow(color: resolvedShadow, radius: style.isPunchAction ? 16 : 12, x: 0, y: style.isPunchAction ? 8 : 6)
            }
            .buttonStyle(ScaleInteractiveStyle())
            .disabled(isLoading)
        }
        
            private var resolvedBackground: AnyShapeStyle {
                switch style {
                case .secondary: return AnyShapeStyle(Color(.secondarySystemGroupedBackground))
                case .ghost:     return AnyShapeStyle(Color.clear)
                case .punchIn:   return AnyShapeStyle(Color.punchInGradient)
                case .punchOut:  return AnyShapeStyle(Color.punchOutGradient)
                default:         return AnyShapeStyle(style.color.gradient)
                }
            }
        
            private var resolvedShadow: Color {
                switch style {
                case .secondary, .ghost: return .clear
                default:                 return style.color.opacity(0.35)
                }
            }
        }
        
        
        
        
        extension Color {
            static let emeraldGreen = Color(red: 0.05, green: 0.70, blue: 0.45)
            static let mintBright = Color(red: 0.20, green: 0.85, blue: 0.55)
        
            static let sunsetOrange = Color(red: 0.95, green: 0.35, blue: 0.15)
            static let coralBright = Color(red: 1.00, green: 0.50, blue: 0.30)
        
            static var punchInGradient: LinearGradient {
                LinearGradient(colors: [.emeraldGreen, .mintBright], startPoint: .topLeading, endPoint: .bottomTrailing)
            }
        
            static var punchOutGradient: LinearGradient {
                LinearGradient(colors: [.sunsetOrange, .coralBright], startPoint: .topLeading, endPoint: .bottomTrailing)
            }
        }
        
        
        
        #Preview("AppButton Showcase") {
            ScrollView {
                VStack(spacing: 20) {
                    HStack(spacing: 14) {
                        AppButton(style: .punchIn)  { print("Punched In") }
                        AppButton(style: .punchOut) { print("Punched Out") }
                    }
        
                    Divider()
                        .padding(.vertical, 8)
        
                    AppButton(style: .primary(label: "Save Changes", icon: "checkmark")) { }
                    AppButton(style: .secondary(label: "Cancel", icon: "xmark")) { }
                    AppButton(style: .destructive(label: "Delete Record", icon: "trash")) { }
                    AppButton(style: .ghost(label: "Learn More", icon: "arrow.right")) { }
                    AppButton(style: .primary(label: "Saving..."), isLoading: true) { }
                }
                .padding()
            }
        }
     
