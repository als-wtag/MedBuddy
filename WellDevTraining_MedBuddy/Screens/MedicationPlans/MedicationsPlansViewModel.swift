import Foundation

let mockPlans: [MedicationPlan] = [
    MedicationPlan(title: "Daily Medication", isActive: true, reminders: [], prescriptionImagePath: nil),
    MedicationPlan(title: "Vitamin Care", isActive: false, reminders: [], prescriptionImagePath: nil),
    MedicationPlan(title: "Dengue Medicines", isActive: false, reminders: [], prescriptionImagePath: nil),
]

final class MedicationsPlansViewModel {
    var plans = [MedicationPlan]()
    
    init(plans: [MedicationPlan] = mockPlans) {
        self.plans = plans
    }
}
