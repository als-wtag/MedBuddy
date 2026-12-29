import UIKit
import SwiftData

@Model
class MedicationPlan {
    @Attribute(.unique)
    var id: UUID
    
    var title: String
    var isActive: Bool
    var prescriptionImage: Data?
    
    @Relationship(
        deleteRule: .cascade,
        inverse: \ReminderItem.plan
    )
    var reminders: [ReminderItem]
    
    init(id: UUID = UUID(), title: String, isActive: Bool, reminders: [ReminderItem], prescriptionImage: Data?) {
        self.id = id
        self.title = title
        self.isActive = isActive
        self.reminders = reminders
        self.prescriptionImage = prescriptionImage
    }
}
