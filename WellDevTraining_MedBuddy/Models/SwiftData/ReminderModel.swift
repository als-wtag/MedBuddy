import Foundation
import SwiftData

enum Weekday: String, Codable, CaseIterable {
    case sunday, monday, tuesday, wednesday
    case thursday, friday, saturday
}

@Model
class MedicationSchedule {
    var startDate: Date
    var endDate: Date?
    var frequency: Int
    var weekdays: [Weekday]
    var times: [DateComponents]
    
    init(startDate: Date, endDate: Date? = nil, frequency: Int, weekdays: [Weekday], times: [DateComponents]) {
        self.startDate = startDate
        self.endDate = endDate
        self.frequency = frequency
        self.weekdays = weekdays
        self.times = times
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
