import Foundation
import SwiftData

@MainActor
protocol MedicationPlansServiceProtocol {
    func fetchMedicationPlans() throws -> [MedicationPlan]
    func insertMedicationPlan(plan: MedicationPlan) throws
    func updateMedicationPlan(forId existingPlanId: UUID, with updatedPlan: MedicationPlan) throws
    func removeMedicationPlan(forId planId: UUID) throws
    func getMedicationPlanById(planId: UUID) -> MedicationPlan?
}

@MainActor
class MedicationPlansService: MedicationPlansServiceProtocol {
    static let shared = MedicationPlansService()
    private let context = PersistenceController.shared.context
    
    private init() {
        
    }
    
    func fetchMedicationPlans() throws -> [MedicationPlan] {
        return try context.fetch(FetchDescriptor<MedicationPlan>())
    }
    
    func insertMedicationPlan(plan: MedicationPlan) throws {
        context.insert(plan)
        try context.save()
    }
    
    func updateMedicationPlan(forId existingPlanId: UUID, with updatedPlan: MedicationPlan) throws {
        if let existingPlan = getMedicationPlanById(planId: existingPlanId) {
            existingPlan.title = updatedPlan.title
            existingPlan.isActive = updatedPlan.isActive
            existingPlan.reminders = updatedPlan.reminders
            existingPlan.prescriptionImage = updatedPlan.prescriptionImage
            try context.save()
        }
    }
    
    func removeMedicationPlan(forId planId: UUID) throws {
        if let targetPlan = getMedicationPlanById(planId: planId) {
            context.delete(targetPlan)
            try context.save()
        }
    }
    
    func getMedicationPlanById(planId: UUID) -> MedicationPlan? {
        let targetPlan = try? context.fetch(FetchDescriptor<MedicationPlan>(predicate: #Predicate {
            $0.id == planId
        })).first
        return targetPlan
    }
}
