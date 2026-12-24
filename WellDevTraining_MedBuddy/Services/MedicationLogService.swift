import Foundation
import SwiftData

@MainActor
protocol MedicationLogServiceProtocol {
    func fetchAllLogs() throws -> [MedicationLog]
    func markTaken(occurrence: DashboardOccurrence, at date: Date) throws
    func markSkipped(occurrence: DashboardOccurrence, at date: Date) throws
    func markMissed(occurrence: DashboardOccurrence, at date: Date) throws
    func getPastMedicines(now: Date) -> [MedicationLog]
}

@MainActor
class MedicationLogService: MedicationLogServiceProtocol {
    static let shared = MedicationLogService()
    private let context: ModelContext = PersistenceController.shared.context
    private let calendar: Calendar

    private init(calendar: Calendar = .current) {
        self.calendar = calendar
    }

    func fetchAllLogs() throws -> [MedicationLog] {
        return try context.fetch(FetchDescriptor<MedicationLog>())
    }
    
    func markTaken(occurrence: DashboardOccurrence, at date: Date) throws {
        try updateLog(occurrence: occurrence, status: .taken, at: date)
    }

    func markSkipped(occurrence: DashboardOccurrence, at date: Date) throws {
        try updateLog(occurrence: occurrence, status: .skipped, at: date)
    }
    
    func markMissed(occurrence: DashboardOccurrence, at date: Date) throws {
        try updateLog(occurrence: occurrence, status: .missed, at: date)
    }

    private func updateLog(occurrence: DashboardOccurrence, status: MedicationLogStatus, at date: Date) throws {
        let reminder = occurrence.reminder
        let scheduledDate = occurrence.scheduledTime
        let reminderID = reminder.id
        let descriptor = FetchDescriptor<MedicationLog>(
            predicate: #Predicate { log in
                return log.reminder.id == reminderID &&
                log.scheduledDate == scheduledDate
            }
        )
        let existingLog = try context.fetch(descriptor).first
        let currentLog: MedicationLog
        if let existingLog {
            currentLog = existingLog
        } else {
            currentLog = MedicationLog(
                reminder: reminder,
                scheduledDate: scheduledDate
            )
            context.insert(currentLog)
        }
        currentLog.status = status
        currentLog.completedAt = date
        try context.save()
    }
    
    func getPastMedicines(now: Date = Date()) -> [MedicationLog] {
        let logs = (try? fetchAllLogs()) ?? []
        return logs.filter { log in log.status != .pending }
            .sorted { first, second in
                let firstDate = first.status == .missed
                ? first.scheduledDate
                : (first.completedAt ?? .distantPast)
                
                let secondDate = second.status == .missed
                ? second.scheduledDate
                : (second.completedAt ?? .distantPast)
                
                return firstDate > secondDate
            }
    }
}
