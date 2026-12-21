import UIKit
import SwiftData

@Model
class MedicationPlan {
    var title: String
    var isActive: Bool
    var reminders: [ReminderItem]
    var prescriptionImage: Data?
    
    init(title: String, isActive: Bool, reminders: [ReminderItem], prescriptionImage: Data?) {
        self.title = title
        self.isActive = isActive
        self.reminders = reminders
        self.prescriptionImage = prescriptionImage
    }
}
