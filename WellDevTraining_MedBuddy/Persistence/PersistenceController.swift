import SwiftData

@MainActor
final class PersistenceController {
    static let shared = PersistenceController()
    let container: ModelContainer
    let context: ModelContext

    private init() {
        do {
            container = try ModelContainer(for: MedicationPlan.self, ReminderItem.self, MedicationLog.self, UserProfile.self, UserNotification.self)
            context = container.mainContext
        } catch {
            fatalError(
                "Failed to initialize SwiftData: \(error)"
            )
        }
    }
}
