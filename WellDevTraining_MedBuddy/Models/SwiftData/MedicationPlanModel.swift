import UIKit
import SwiftData

@Model
class MedicationPlan {
    var isActive: Bool
    var reminders: [ReminderItem]
    var prescriptionImagePath: String?
    
    init(isActive: Bool, reminders: [ReminderItem], prescriptionImagePath: String?) {
        self.isActive = isActive
        self.reminders = reminders
        self.prescriptionImagePath = prescriptionImagePath
    }
}
