//
//  EditProfileSheetView.swift
//  HRAPP
//
//  Created by Sreynaet.NHAN on 26/6/26.
//

import SwiftUI

private let teal = Color(red: 0.06, green: 0.43, blue: 0.34)

struct EditProfileSheet: View {
    @Binding var isPresented: Bool
    @Binding var username: String
    @Binding var role: String
    @Binding var email: String

    @State private var draftName: String  = ""
    @State private var draftRole: String  = ""
    @State private var draftEmail: String = ""
    @FocusState private var focusedField: Field?

    enum Field { case name, role, email }

    var body: some View {
        VStack(spacing: 0) {

            // Handle
            RoundedRectangle(cornerRadius: 2.5, style: .continuous)
                .fill(Color.secondary.opacity(0.3))
                .frame(width: 36, height: 5)
                .padding(.top, 10)
                .padding(.bottom, 20)

            // Title row
            HStack {
                Button("Cancel") {
                    isPresented = false
                }
                .font(.system(.subheadline, design: .rounded))
                .foregroundColor(.secondary)

                Spacer()

                Text("Edit profile")
                    .font(.system(.headline, design: .rounded))
                    .fontWeight(.bold)

                Spacer()

                Button("Save") {
                    username = draftName
                    role     = draftRole
                    email    = draftEmail
                    HapticManager.shared.triggerImpact(style: .medium)
                    isPresented = false
                }
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.bold)
                .foregroundColor(teal)
                .disabled(draftName.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)

            // Avatar preview + tap to change
            VStack(spacing: 8) {
                ZStack(alignment: .bottomTrailing) {
                    Circle()
                        .fill(teal)
                        .frame(width: 72, height: 72)
                        .overlay(
                            Text(initials(from: draftName))
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        )

                    Circle()
                        .fill(Color.white)
                        .frame(width: 24, height: 24)
                        .overlay(
                            Image(systemName: "camera.fill")
                                .font(.system(size: 10, weight: .semibold))
                                .foregroundColor(teal)
                        )
                        .overlay(Circle().stroke(Color.primary.opacity(0.06), lineWidth: 1))
                }

                Text("Change photo")
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(teal)
            }
            .padding(.bottom, 28)

            // Fields
            VStack(spacing: 14) {
                EditField(
                    label: "Full name",
                    placeholder: "Your full name",
                    text: $draftName,
                    icon: "person.fill",
                    focus: $focusedField,
                    field: .name
                )
                EditField(
                    label: "Job title",
                    placeholder: "Your role",
                    text: $draftRole,
                    icon: "briefcase.fill",
                    focus: $focusedField,
                    field: .role
                )
                EditField(
                    label: "Email",
                    placeholder: "your@email.com",
                    text: $draftEmail,
                    icon: "envelope.fill",
                    focus: $focusedField,
                    field: .email,
                    keyboardType: .emailAddress
                )
            }
            .padding(.horizontal, 20)

            Spacer()
        }
        .onAppear {
            draftName  = username
            draftRole  = role
            draftEmail = email
        }
    }

    private func initials(from name: String) -> String {
        let parts = name.split(separator: " ")
        if parts.count >= 2 {
            return "\(parts[0].prefix(1))\(parts[1].prefix(1))".uppercased()
        }
        return name.prefix(2).uppercased()
    }
}



struct EditField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    let icon: String
    var focus: FocusState<EditProfileSheet.Field?>.Binding
    let field: EditProfileSheet.Field
    var keyboardType: UIKeyboardType = .default

    @Environment(\.colorScheme) var colorScheme

    var isFocused: Bool { focus.wrappedValue == field }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundColor(.secondary)
                .textCase(.uppercase)
                .tracking(0.4)

            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(isFocused ? teal : .secondary)
                    .frame(width: 20)

                TextField(placeholder, text: $text)
                    .font(.system(.subheadline, design: .rounded))
                    .focused(focus, equals: field)
                    .keyboardType(keyboardType)
                    .autocorrectionDisabled()
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(colorScheme == .dark ? Color(.systemGray6) : Color(.systemGray6).opacity(0.5))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(isFocused ? teal : Color.clear, lineWidth: 1.5)
            )
            .animation(.easeInOut(duration: 0.2), value: isFocused)
        }
    }
}
