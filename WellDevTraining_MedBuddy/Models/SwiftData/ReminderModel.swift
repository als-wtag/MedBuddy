import Foundation
import SwiftData

enum Weekday: String, Codable, CaseIterable {
    case sunday, monday, tuesday, wednesday
    case thursday, friday, saturday
}

@Model
class ReminderItem {
    @Attribute(.unique) var id: UUID
    var medicine: MedicineSummary
    var dosage: String
    var schedule: MedicationSchedule
    var isReminderEnabled: Bool
    var plan: MedicationPlan?
    @Relationship(deleteRule: .cascade, inverse: \MedicationLog.reminder)
    var logs: [MedicationLog] = []
    
    init(id: UUID = UUID(), medicine: MedicineSummary, dosage: String, schedule: MedicationSchedule, isReminderEnabled: Bool) {
        self.id = id
        self.medicine = medicine
        self.dosage = dosage
        self.schedule = schedule
        self.isReminderEnabled = isReminderEnabled
    }
}
