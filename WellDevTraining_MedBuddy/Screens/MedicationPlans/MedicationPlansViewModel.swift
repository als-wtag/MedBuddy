import Foundation
import SwiftData

@MainActor
final class MedicationsPlansViewModel {
    var plans = [MedicationPlan]()
    
    func insertPlan(plan: MedicationPlan) {
        plans.append(plan)
    }
    
    func updatePlan(at index: Int, with updatedPlan: MedicationPlan) {
        plans[index] = updatedPlan
    }
    
    func removePlan(at index: Int) {
        plans.remove(at: index)
    }
}
