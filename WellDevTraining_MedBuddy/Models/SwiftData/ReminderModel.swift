import Foundation
import SwiftData

@Model
class MedicationSchedule {
    var startDate: Date
    var endDate: Date?
    var weekdays: [Weekday]
    var time: DateComponents
    
    init(startDate: Date, endDate: Date? = nil, weekdays: [Weekday], time: DateComponents) {
        self.startDate = startDate
        self.endDate = endDate
        self.weekdays = weekdays
        self.time = time
    }
}

@Model
class ReminderItem {
    var id: UUID
    var medicine: Medicine
    var dosage: String
    var schedule: MedicationSchedule
    var isReminderEnabled: Bool
    
    init(id: UUID, medicine: Medicine, dosage: String, schedule: MedicationSchedule, isReminderEnabled: Bool) {
        self.id = id
        self.medicine = medicine
        self.dosage = dosage
        self.schedule = schedule
        self.isReminderEnabled = isReminderEnabled
    }
}
