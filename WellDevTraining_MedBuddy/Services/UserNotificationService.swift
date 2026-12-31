import Foundation
import SwiftData

@MainActor
protocol UserNotificationServiceProtocol {
    func createUserNotification(notification: UserNotification) throws
    func getAllUserNotifications() -> [UserNotification]
    func getUserNotification(forId id: UUID) -> UserNotification?
    func markNotificationAsRead(forId id: UUID)
    func markNotificationAsUnread(forId id: UUID)
    func deleteUserNotification(forId id: UUID) throws
}

@MainActor
class UserNotificationService: UserNotificationServiceProtocol {
    private let context = PersistenceController.shared.context
    static let shared = UserNotificationService()
    
    private init() {}
    
    
    func createUserNotification(notification: UserNotification) throws {
        context.insert(notification)
    }
    
    func getAllUserNotifications() -> [UserNotification] {
        return (try? context.fetch(FetchDescriptor<UserNotification>())) ?? []
    }
    
    func getUserNotification(forId id: UUID) -> UserNotification? {
        let descriptor = FetchDescriptor<UserNotification>(predicate: #Predicate { $0.id == id})
        return try? context.fetch(descriptor).first
    }
    
    func markNotificationAsRead(forId id: UUID) {
        if let targetNotification = getUserNotification(forId: id) {
            targetNotification.isRead = true
        }
    }
    
    func markNotificationAsUnread(forId id: UUID) {
        if let targetNotification = getUserNotification(forId: id) {
            targetNotification.isRead = false
        }
    }
    
    func deleteUserNotification(forId id: UUID) throws {
        if let targetNotification = getUserNotification(forId: id) {
            context.delete(targetNotification)
        }
    }
}
