import Foundation

struct EmptyResponse: Decodable {}

private struct APIErrorResponse: Decodable {
    let success: Bool
    let message: String
}

enum HTTPMethod: String {
    case GET    = "GET"
    case POST   = "POST"
    case PUT    = "PUT"
    case DELETE = "DELETE"
    case PATCH  = "PATCH"
}

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case redirected(Int)
    case clientError(Int)
    case serverError(Int)

    var errorDescription: String? {
        switch self {
        case .invalidURL:          return "Invalid URL"
        case .noData:              return "No data received"
        case .decodingError:       return "Failed to parse response"
        case .redirected(let c):   return "Redirected (\(c))"
        case .clientError(let c):  return "Client error (\(c))"
        case .serverError(let c):  return "Server error (\(c))"
        }
    }
}

private func networkError(for code: Int) -> NetworkError {
    switch code {
    case 300...399: return .redirected(code)
    case 400...499: return .clientError(code)
    default:        return .serverError(code)
    }
}

final class APIManager: Sendable {

    static let shared = APIManager()
    private init() {}

    func request<T: Decodable>(
        _ type: T.Type = T.self,
        endpoint: Endpoints,
        method: HTTPMethod = .GET,
        body: [String: Any]? = nil
    ) async throws -> T {

        guard let url = URL(string: "\(Constants.API.baseURL)\(endpoint.rawValue)") else {
            throw NetworkError.invalidURL
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let token = AuthManager.shared.getToken()
        if !token.isEmpty {
            urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body {
            do {
                urlRequest.httpBody = try JSONSerialization.data(withJSONObject: body)
            } catch {
                print("❌ Body encoding error:", error.localizedDescription)
                throw NetworkError.noData
            }
        }

        print("📡 [\(method.rawValue)] \(url.absoluteString)")

        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await URLSession.shared.data(for: urlRequest)
        } catch {
            print("❌ Network error:", error.localizedDescription)
            throw NetworkError.noData
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            print("❌ Invalid response")
            throw NetworkError.noData
        }

        let statusCode = httpResponse.statusCode
        print("📥 Status:", statusCode)

        guard 200...299 ~= statusCode else {
            let error = networkError(for: statusCode)
            print("❌ HTTP \(statusCode):", error.errorDescription ?? "Unknown")

            if let bodyString = String(data: data, encoding: .utf8), !bodyString.isEmpty {
                print("📩 Error body:", bodyString)
            }

            // ✅ Only logout on real auth failure, not missing token
            if statusCode == 401 {
                if let errorBody = try? JSONDecoder().decode(APIErrorResponse.self, from: data),
                   errorBody.message == "No token provided" {
                    print("⚠️ 401 — No token attached to request, skipping logout")
                } else {
                    await MainActor.run { AuthManager.shared.logout() }
                }
            }

            throw error
        }

        print("📩 Raw JSON:", String(data: data, encoding: .utf8) ?? "empty")

        do {
            return try JSONDecoder().decode(type, from: data)
        } catch {
            print("❌ Decoding error:", error)
            throw NetworkError.decodingError
        }
    }
}
