import Foundation
import Combine

class AttendanceViewModel: ObservableObject {
    @Published var records: [AttendanceRecord] = []
    @Published var isLoading: Bool = false
    @Published var alertMessage: String? = nil
    
    private let baseURL = "http://192.168.32.9:1999/api/attendance"

    func fetchHistory() {
        
        let token = AuthManager.shared.getToken()
        
        
        guard !token.isEmpty else {
            print("❌ Dashboard: Cannot fetch history because user is not logged in.")
            return
        }

        guard let url = URL(string: baseURL) else { return }
        var request = URLRequest(url: url)
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Accept")

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                print("Network Error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else { return }
            
            do {
                let decodedResponse = try JSONDecoder().decode(AttendanceResponse.self, from: data)
                DispatchQueue.main.async {
                  
                    self.records = decodedResponse.records ?? []
                }
            } catch {
                print("Parsing Error: \(error)")
                if let rawJSON = String(data: data, encoding: .utf8) {
                    print("Raw JSON that failed: \(rawJSON)")
                }
            }
        }.resume()
    }

    func punchAction(isPunchIn: Bool) {
        let token = AuthManager.shared.getToken()
        guard !token.isEmpty else { return }

        let endpoint = isPunchIn ? "punch-in" : "punch-out"
        guard let url = URL(string: "\(baseURL)/\(endpoint)") else { return }
        
        DispatchQueue.main.async { self.isLoading = true }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { _, _, _ in
            DispatchQueue.main.async {
                self.isLoading = false
                self.alertMessage = isPunchIn ? "Punched In Successfully" : "Punched Out Successfully"
                self.fetchHistory() // Refresh the list
            }
        }.resume()
    }
}
