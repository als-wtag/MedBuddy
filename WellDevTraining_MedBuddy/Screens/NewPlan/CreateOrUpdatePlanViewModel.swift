import Foundation

enum PlanCreationMode {
    case create
    case update(MedicationPlan)
}

@MainActor
class CreateOrUpdatePlanViewModel {

    var reminderItems: [ReminderItem]
    private let creationMode: PlanCreationMode
    
    init(creationMode: PlanCreationMode = .create) {
        self.creationMode = creationMode
        switch creationMode {
        case .create:
            reminderItems = []
        case .update(let medicationPlan):
            reminderItems = medicationPlan.reminders
        }
    }
    
    func addReminderItem(_ reminderItem: ReminderItem) {
        reminderItems.append(reminderItem)
    }
    
    func updateReminderItem(_ reminderItem: ReminderItem) {
        if let targetIndex = reminderItems.firstIndex(where: {$0.id == reminderItem.id}) {
            reminderItems[targetIndex] = reminderItem
        }
    }
    
    func removeReminderItem(at index: Int) {
        reminderItems.remove(at: index)
    }
}
