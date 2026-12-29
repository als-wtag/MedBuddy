import Foundation

enum PlanCreationMode {
    case create
    case update(MedicationPlan)
}

@MainActor
class CreateOrUpdatePlanViewModel {

    var reminderItems: [ReminderItem]
    private let medicationPlansService: MedicationPlansServiceProtocol
    private let creationMode: PlanCreationMode
    
    init(medicationPlansService: MedicationPlansServiceProtocol? = nil, creationMode: PlanCreationMode = .create) {
        self.medicationPlansService = medicationPlansService ?? MedicationPlansService.shared
        self.creationMode = creationMode
        switch creationMode {
        case .create:
            reminderItems = []
        case .update(let medicationPlan):
            reminderItems = (medicationPlansService?.getMedicationPlanById(planId: medicationPlan.id)?.reminders) ?? []
        }
    }
    
    func addReminderItem(_ reminderItem: ReminderItem) {
        reminderItems.append(reminderItem)
    }
    
    func updateReminderItem(_ reminderItem: ReminderItem) {
        if let targetIndex = reminderItems.firstIndex(where: {$0.id == reminderItem.id}) {
            reminderItems[targetIndex].medicine = reminderItem.medicine
            reminderItems[targetIndex].dosage = reminderItem.dosage
            reminderItems[targetIndex].schedule = reminderItem.schedule
            reminderItems[targetIndex].isReminderEnabled = reminderItem.isReminderEnabled
            reminderItems[targetIndex].plan = reminderItem.plan
            reminderItems[targetIndex].logs = reminderItem.logs
        }
    }
    
    func removeReminderItem(at index: Int) {
        reminderItems.remove(at: index)
    }
}
