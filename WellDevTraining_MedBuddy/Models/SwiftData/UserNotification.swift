import Foundation
import SwiftData

@Model
class UserNotification {
    @Attribute(.unique) var id: UUID
    var title: String
    var message: String
    var type: NotificationType
    var medicationPlanID: UUID?
    var reminderItemID: UUID?
    var medicationLogID: UUID?
    var createdAt: Date
    var isRead: Bool
    var readAt: Date?

    init(
        id: UUID = UUID(),
        title: String,
        message: String,
        type: NotificationType,
        medicationPlanID: UUID? = nil,
        reminderItemID: UUID? = nil,
        medicationLogID: UUID? = nil
    ) {
        self.id = id
        self.title = title
        self.message = message
        self.type = type
        self.medicationPlanID = medicationPlanID
        self.reminderItemID = reminderItemID
        self.medicationLogID = medicationLogID
        self.isRead = false
        self.createdAt = .now
        self.readAt = nil
    }
}

enum NotificationType: String, Codable, CaseIterable {
    case medicationMissed
    case medicationTaken
    case medicationSkipped
    case planCreated
    case planUpdated
    case planCompleted
    case general
}
