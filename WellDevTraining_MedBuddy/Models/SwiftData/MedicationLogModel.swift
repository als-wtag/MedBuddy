import Foundation
import SwiftData

@Model
class MedicationLog {
    @Attribute(.unique) var id: UUID
    var reminder: ReminderItem
    var scheduledDate: Date
    var completedAt: Date?
    var status: MedicationLogStatus
    
    init(id: UUID = UUID(), reminder: ReminderItem, scheduledDate: Date, completedAt: Date? = nil, status: MedicationLogStatus = .pending) {
        self.id = id
        self.reminder = reminder
        self.scheduledDate = scheduledDate
        self.completedAt = completedAt
        self.status = status
    }
}

enum MedicationLogStatus: String, Codable {
    case pending
    case taken
    case skipped
    case missed
}
