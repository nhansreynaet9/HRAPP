import Foundation

struct LeaveService {

    static func submitLeave(_ request: LeaveRequest, token: String) async throws {
        let urlString = Constants.API.baseURL + Constants.Endpoints.permissions

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try JSONEncoder().encode(request)

        print("📡 [LeaveService] POST → \(urlString)")

        let (data, response) = try await URLSession.shared.data(for: urlRequest)

        guard let http = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        let raw = String(data: data, encoding: .utf8) ?? "empty"
        print("📩 [LeaveService] Status : \(http.statusCode)")
        print("📩 [LeaveService] Body   : \(raw)")

        guard (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
    }
}
