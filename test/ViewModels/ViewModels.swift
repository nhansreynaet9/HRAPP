import SwiftUI
import Combine

class AuthViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    func performLogin(email: String, pass: String, completion: @escaping (Bool) -> Void) {
        self.isLoading = true
        self.errorMessage = nil
        
        let body = ["email": email, "password": pass]
        
        APIService.shared.login(credentials: body) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                case .success(let response):
                    if response.success, let token = response.accessToken {
                        // --- THE FIX IS HERE ---
                        // Save the token to UserDefaults before moving to the next screen
                        AuthManager.shared.saveToken(token)
                        // -----------------------
                        
                        completion(true)
                    } else {
                        self.errorMessage = response.message ?? "Invalid credentials"
                        completion(false)
                    }
                case .failure(let error):
                    print("Login Error: \(error)")
                    self.errorMessage = "Connection failed. Check your server."
                    completion(false)
                }
            }
        }
    }
}
