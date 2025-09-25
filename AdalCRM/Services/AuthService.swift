import Foundation

final class AuthService {
    static let shared = AuthService()
    private init() {}

    private let baseURL = "http://localhost:8000/api/auth/login/"
    private let tokenKey = "accessToken"
    private let currentUserKey = "currentUser"

    private let userDefaults = UserDefaults.standard

    // MARK: - Login
    func login(username: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        guard let url = URL(string: baseURL) else {
            completion(.failure(NetworkError.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: String] = [
            "username": username,
            "password": password
        ]
        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                DispatchQueue.main.async { completion(.failure(error)) }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async { completion(.failure(NetworkError.noData)) }
                return
            }

            do {
                let response = try JSONDecoder().decode(LoginResponse.self, from: data)

                // сохраняем токен и пользователя
                self.saveAccessToken(response.access)
                self.saveCurrentUser(response.user)

                DispatchQueue.main.async { completion(.success(response.user)) }
            } catch {
                DispatchQueue.main.async { completion(.failure(error)) }
            }
        }.resume()
    }

    // MARK: - Token storage
    private func saveAccessToken(_ token: String) {
        userDefaults.set(token, forKey: tokenKey)
    }

    private func saveCurrentUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: currentUserKey)
        }
    }

    func getCurrentUser() -> User? {
        if let data = userDefaults.data(forKey: currentUserKey) {
            return try? JSONDecoder().decode(User.self, from: data)
        }
        return nil
    }

    func getAccessToken() -> String? {
        return userDefaults.string(forKey: tokenKey)
    }

    func logout() {
        userDefaults.removeObject(forKey: tokenKey)
        userDefaults.removeObject(forKey: currentUserKey)
    }
}


extension AuthService {
    var isLoggedIn: Bool {
        return getAccessToken() != nil
    }
}


