import Foundation
import SwiftData

@MainActor
final class UpcomingMedicinesViewModel {
    private let context = PersistenceController.shared.context
    private let medicationLogService: MedicationLogServiceProtocol
    private(set) var pastMedicines: [MedicationLog] = []

    init(medicationLogService: MedicationLogServiceProtocol? = nil) {
        self.medicationLogService = medicationLogService ?? MedicationLogService.shared
    }
    
    func loadPastMedicines() {
        pastMedicines = medicationLogService.getPastMedicines(now: Date())
    }
}
