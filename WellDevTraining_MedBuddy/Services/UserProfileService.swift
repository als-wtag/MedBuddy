import Foundation
import SwiftData

@MainActor
protocol UserProfileServiceProtocol {
    func registerUser(user: UserProfile) throws
    func getUserInfo() -> UserProfile?
    func deleteUser() throws
}

@MainActor
class UserProfileService: UserProfileServiceProtocol {
    private let context = PersistenceController.shared.context
    static let shared = UserProfileService()
    
    private init() {}
    
    func registerUser(user: UserProfile) throws {
        context.insert(user)
    }
    
    func getUserInfo() -> UserProfile? {
        return try? context.fetch(FetchDescriptor<UserProfile>()).first ?? UserProfile(firstName: "Sarowar", lastName: "Minhaj")
    }
    
    func deleteUser() throws {
        if let user = getUserInfo() {
            context.delete(user)
        }
    }
}
