import UIKit
import SwiftData

@Model
class MedicationPlan {
    var title: String
    var isActive: Bool
    var reminders: [ReminderItem]
    var prescriptionImagePath: String?
    
    init(title: String, isActive: Bool, reminders: [ReminderItem], prescriptionImagePath: String?) {
        self.title = title
        self.isActive = isActive
        self.reminders = reminders
        self.prescriptionImagePath = prescriptionImagePath
    }
}
