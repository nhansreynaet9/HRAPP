import SwiftUI

struct Login: View {
    @Binding var isLoggedIn: Bool
    
  
    @StateObject private var authVM = AuthViewModel()

    @State private var isLogin = true
    @State private var email = ""
    @State private var password = ""
    @State private var fullName = ""
    @State private var showPassword = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // PREMIUM BACKGROUND
                LinearGradient(colors: [.white, Color(.systemGray6)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    // HEADER SECTION
                    VStack(spacing: 12) {
                        Image(systemName: "shield.shared.gradient.badge.checkmark")
                            .font(.system(size: 60))
                            .foregroundStyle(.blue.gradient)
                            .padding(.bottom, 10)
                        
                        Text(isLogin ? "Welcome Back" : "Create Account")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                        
                        Text(isLogin ? "Sign in to manage your workforce" : "Join OwnerDesk and start scaling")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)
                    
                    // TAB SWITCHER
                    HStack {
                        AuthTabButton(title: "Log In", isSelected: isLogin) {
                            withAnimation(.spring()) { isLogin = true }
                        }
                        AuthTabButton(title: "Sign Up", isSelected: !isLogin) {
                            withAnimation(.spring()) { isLogin = false }
                        }
                    }
                    .padding(5)
                    .background(Color(.systemGray5).opacity(0.5))
                    .cornerRadius(16)
                    
                  
                    VStack(spacing: 16) {
                        if !isLogin {
                            AuthField(icon: "person", placeholder: "Full Name", text: $fullName)
                        }
                        
                        AuthField(icon: "envelope", placeholder: "Email Address", text: $email)
                        
                        HStack {
                            Image(systemName: "lock")
                                .foregroundColor(.blue)
                                .frame(width: 30)
                            
                            if showPassword {
                                TextField("Password", text: $password)
                            } else {
                                SecureField("Password", text: $password)
                            }
                            
                            Button(action: { showPassword.toggle() }) {
                                Image(systemName: showPassword ? "eye.slash" : "eye")
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.02), radius: 5, x: 0, y: 2)
                        
                     
                        if let error = authVM.errorMessage {
                            Text(error)
                                .font(.caption)
                                .foregroundColor(.red)
                                .transition(.opacity)
                        }
                    }
                    
                    if isLogin {
                        Button("Forgot Password?") { }
                            .font(.footnote)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    
                   
                    Button(action: {
                        handleAuth()
                    }) {
                        HStack {
                            if authVM.isLoading {
                                ProgressView()
                                    .tint(.white)
                                    .padding(.trailing, 8)
                            }
                            Text(isLogin ? "Sign In" : "Get Started")
                                .font(.headline)
                        }
                      
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color.blue.gradient)
                        .cornerRadius(16)
                        .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    .disabled(authVM.isLoading || email.isEmpty || password.isEmpty)
                    .padding(.top, 10)
                    
                    Spacer()
                }
                .padding(24)
            }
        }
    }
    
    // AUTH LOGIC HANDLER
    private func handleAuth() {
        if isLogin {
            authVM.performLogin(email: email, pass: password) { success in
                if success {
                    withAnimation(.spring()) { isLoggedIn = true }
                }
            }
        } else {

            print("Signup requested for \(fullName)")
        }
    }
}

// MARK: - SUPPORTING COMPONENTS


struct AuthTabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(isSelected ? Color.white : Color.clear)
                .foregroundColor(isSelected ? .primary : .secondary)
                .cornerRadius(12)
                .shadow(color: .black.opacity(isSelected ? 0.05 : 0), radius: 5)
        }
    }
}

struct AuthField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 30)
            
            TextField(placeholder, text: $text)
                .textInputAutocapitalization(.none)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.02), radius: 5, x: 0, y: 2)
    }
}
