import Foundation
import SwiftData

@MainActor
class DashboardViewModel {
    private let medicationPlansService: MedicationPlansServiceProtocol
    private let dashboardService: DashboardServiceProtocol
    private let medicationLogService: MedicationLogServiceProtocol
    private(set) var dashboardData: DashboardData?
    
    init(medicationPlansService: MedicationPlansServiceProtocol? = nil, dashboardService: DashboardServiceProtocol? = nil, logService: MedicationLogServiceProtocol? = nil) {
        self.medicationPlansService = medicationPlansService ?? MedicationPlansService.shared
        self.dashboardService = dashboardService ?? DashboardService.shared
        self.medicationLogService = logService ?? MedicationLogService.shared
    }

    func refreshDashboard() {
        do {
            let now = Date()
            let medicationPlans = (try? medicationPlansService.fetchMedicationPlans()) ?? []

            let activeReminders = medicationPlans
                .filter { $0.isActive }
                .flatMap { $0.reminders }
                .filter { $0.isReminderEnabled }

            var medicationLogs = (try? medicationLogService.fetchAllLogs()) ?? []
            let overdueOccurrences = dashboardService.getOverdueOccurrences(
                    reminders: activeReminders,
                    logs: medicationLogs
                )

            for overdueOccurrence in overdueOccurrences {
                try medicationLogService.markMissed(
                    occurrence: overdueOccurrence,
                    at: now
                )
            }
            medicationLogs = (try? medicationLogService.fetchAllLogs()) ?? []
            dashboardData = dashboardService.getDashboardData(
                plans: medicationPlans,
                logs: medicationLogs
            )
        } catch {
            print("Dashboard refresh failed:", error)
        }
    }

    func takeNow(_ occurrence: DashboardOccurrence) {
        do {
            try medicationLogService.markTaken(occurrence: occurrence, at: Date())
            refreshDashboard()
        } catch {
            print("Failed to mark medicine as taken:", error)
        }
    }

    func skipThisTime(_ occurrence: DashboardOccurrence) {
        do {
            try medicationLogService.markSkipped(occurrence: occurrence, at: Date())
            refreshDashboard()
        } catch {
            print("Failed to skip medicine:", error)
        }
    }
}
