import Foundation
import SwiftData

@MainActor
protocol UserProfileServiceProtocol {
    func registerUser(user: UserProfile) throws
    func getUserInfo() -> UserProfile?
    func deleteUser(user: UserProfile) throws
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
    
    func deleteUser(user: UserProfile) throws {
        context.delete(user)
    }
}
