import Foundation
import SwiftData

@MainActor
final class MedicationsPlansViewModel {
    var plans = [MedicationPlan]()
    private let medicationPlansService: MedicationPlansServiceProtocol
    
    init(medicationPlansService: MedicationPlansServiceProtocol? = nil) {
        self.medicationPlansService = medicationPlansService ?? MedicationPlansService.shared
        loadMedicationPlans()
    }
    
    func loadMedicationPlans() {
        let plans = (try? medicationPlansService.fetchMedicationPlans()) ?? []
        self.plans = plans
    }
    
    func insertPlan(plan: MedicationPlan) {
        try? medicationPlansService.insertMedicationPlan(plan: plan)
        loadMedicationPlans()
    }
    
    func updatePlan(at index: Int, with updatedPlan: MedicationPlan) {
        try? medicationPlansService.updateMedicationPlan(forId: plans[index].id, with: updatedPlan)
        loadMedicationPlans()
    }
    
    func removePlan(at index: Int) {
        try? medicationPlansService.removeMedicationPlan(forId: plans[index].id)
        loadMedicationPlans()
    }
    
    func removePlan(forId id: UUID) {
        try? medicationPlansService.removeMedicationPlan(forId: id)
        loadMedicationPlans()
    }
}
