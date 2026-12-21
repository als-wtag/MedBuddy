import Foundation

let mockPlans: [MedicationPlan] = [
    MedicationPlan(title: "Daily Medication", isActive: true, reminders: [], prescriptionImage: nil),
    MedicationPlan(title: "Vitamin Care", isActive: false, reminders: [], prescriptionImage: nil),
    MedicationPlan(title: "Dengue Medicines", isActive: false, reminders: [], prescriptionImage: nil),
]

final class MedicationsPlansViewModel {
    var plans = [MedicationPlan]()
    
    init(plans: [MedicationPlan] = mockPlans) {
        self.plans = plans
    }
}
