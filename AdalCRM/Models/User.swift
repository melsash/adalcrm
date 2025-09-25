
import Foundation
// MARK: - User


struct User: Codable {
    let id: Int
    let username: String
    let email: String?
    let phone: String?
    let firstName: String?
    let lastName: String?
    let role: UserRole
    let isActive: Bool
    let dateJoined: String   // 👈 добавил

    enum CodingKeys: String, CodingKey {
        case id
        case username
        case email
        case phone
        case role
        case firstName = "first_name"
        case lastName = "last_name"
        case isActive = "is_active"
        case dateJoined = "date_joined"
    }

    /// Удобное объединённое имя
    var fullName: String {
        let first = firstName ?? ""
        let last = lastName ?? ""
        let full = "\(first) \(last)".trimmingCharacters(in: .whitespaces)
        return full.isEmpty ? username : full
    }
}


// MARK: - UserRole
enum UserRole: String, Codable, CaseIterable {
    case courier
    case washer
    case washerAssistant
    case manager
    case admin
    case director

    /// Локализованное отображение роли
    var displayName: String {
        switch self {
        case .courier: return "Курьер"
        case .washer: return "Мойщик"
        case .washerAssistant: return "Помощник мойщика"
        case .manager: return "Менеджер"
        case .admin: return "Администратор"
        case .director: return "Директор"
        }
    }
}

// MARK: - Login Request
struct LoginRequest: Encodable {
    let username: String
    let password: String
}

// MARK: - Login Response

struct LoginResponse: Decodable {
    let refresh: String
    let access: String
    let user: User
}
