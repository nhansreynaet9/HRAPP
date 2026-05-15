import SwiftUI

struct Profile: View {
    @State private var notificationsEnabled = true
    @State private var darkMode = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        
                        // 1. PROFILE HEADER
                        VStack(spacing: 15) {
                            ZStack(alignment: .bottomTrailing) {
                                Circle()
                                    .fill(.blue.gradient)
                                    .frame(width: 100, height: 100)
                                    .overlay(
                                        Text("SN")
                                            .font(.system(size: 36, weight: .bold))
                                            .foregroundColor(.white)
                                    )
                                
                                Circle()
                                    .fill(.white)
                                    .frame(width: 32, height: 32)
                                    .shadow(radius: 4)
                                    .overlay(
                                        Image(systemName: "camera.fill")
                                            .font(.system(size: 14))
                                            .foregroundColor(.blue)
                                    )
                            }
                            
                            VStack(spacing: 4) {
                                Text("Nhan Sreynaet")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                Text("Mobile App Developer")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.top, 20)

        
                        VStack(spacing: 12) {
                            HStack {
                                InfoRow(label: "ID Number", value: "EMP-2026", icon: "number")
                                Divider().frame(height: 30)
                                InfoRow(label: "Joined", value: "Dec 2025", icon: "calendar")
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .shadow(color: .black.opacity(0.02), radius: 10, x: 0, y: 5)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Account Settings")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                                .padding(.leading, 10)
                            
                            VStack(spacing: 0) {
                                NavigationLink(destination: Text("Edit Profile")) {
                                    SettingsRow(icon: "person.circle.fill", title: "Personal Information", color: .blue)
                                }
                                Divider().padding(.leading, 50)
                                ToggleRow(icon: "bell.badge.fill", title: "Notifications", color: .red, isOn: $notificationsEnabled)
                                Divider().padding(.leading, 50)
                                ToggleRow(icon: "moon.fill", title: "Dark Mode", color: .indigo, isOn: $darkMode)
                            }
                            .background(Color.white)
                            .cornerRadius(20)
                        }

                        // 4. SUPPORT & LOGOUT
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Support")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                                .padding(.leading, 10)
                            
                            VStack(spacing: 0) {
                                SettingsRow(icon: "questionmark.circle.fill", title: "Help Center", color: .green)
                                Divider().padding(.leading, 50)
                                SettingsRow(icon: "arrow.right.circle.fill", title: "Log Out", color: .gray, isDestructive: true)
                            }
                            .background(Color.white)
                            .cornerRadius(20)
                        }
                        
                        Text("App Version 1.0.4 (Beta)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .padding(.top, 10)

                        Spacer(minLength: 40)
                    }
                    .padding()
                }
            }
            .navigationTitle("Profile")
        }
    }
}

// MARK: - Supporting Components

struct InfoRow: View {
    let label: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(.blue)
            Text(value)
                .fontWeight(.bold)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    var isDestructive: Bool = false
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .foregroundColor(.white)
                .font(.system(size: 14, weight: .bold))
                .frame(width: 30, height: 30)
                .background(color.gradient)
                .cornerRadius(8)
            
            Text(title)
                .foregroundColor(isDestructive ? .red : .primary)
            
            Spacer()
            
            if !isDestructive {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.secondary.opacity(0.5))
            }
        }
        .padding()
    }
}

struct ToggleRow: View {
    let icon: String
    let title: String
    let color: Color
    @Binding var isOn: Bool
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .foregroundColor(.white)
                .font(.system(size: 14, weight: .bold))
                .frame(width: 30, height: 30)
                .background(color.gradient)
                .cornerRadius(8)
            
            Toggle(title, isOn: $isOn)
                .tint(.blue)
        }
        .padding()
    }
}
