import Foundation
import SwiftData

@Model
class MedicationSchedule {
    var startDate: Date
    var endDate: Date?
    var weekdays: [Weekday]
    var hour: Int
    var minute: Int
    
    init(startDate: Date, endDate: Date? = nil, weekdays: [Weekday], hour: Int, minute: Int) {
        self.startDate = startDate
        self.endDate = endDate
        self.weekdays = weekdays
        self.hour = hour
        self.minute = minute
    }
}

@Model
class ReminderItem {
    @Attribute(.unique)
    var id: UUID
    
    var medicine: MedicineSummary
    var dosage: String
    var schedule: MedicationSchedule
    var isReminderEnabled: Bool
    var plan: MedicationPlan?
    
    @Relationship(
        deleteRule: .cascade,
        inverse: \MedicationLog.reminder
    )
    var logs: [MedicationLog] = []
    
    init(id: UUID = UUID(), medicine: MedicineSummary, dosage: String, schedule: MedicationSchedule, isReminderEnabled: Bool) {
        self.id = id
        self.medicine = medicine
        self.dosage = dosage
        self.schedule = schedule
        self.isReminderEnabled = isReminderEnabled
    }
}

@Model
class MedicineSummary {
    @Attribute(.unique)
    var id: UUID
    var brandName: String
    var genericName: String?
    var dosageForm: String?
    var strength: String?
    var manufacturer: String?
    
    init(id: UUID = UUID(), brandName: String, genericName: String? = nil, dosageForm: String? = nil, strength: String? = nil, manufacturer: String? = nil) {
        self.id = id
        self.brandName = brandName
        self.genericName = genericName
        self.dosageForm = dosageForm
        self.strength = strength
        self.manufacturer = manufacturer
    }
    
    init(from medicine: Medicine) {
        self.id = UUID()
        self.brandName = medicine.brandName
        self.genericName = medicine.genericName
        self.dosageForm = medicine.dosageForm
        self.strength = medicine.strength
        self.manufacturer = medicine.manufacturer
    }
}

@Model
class MedicationLog {
    @Attribute(.unique)
    var id: UUID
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

