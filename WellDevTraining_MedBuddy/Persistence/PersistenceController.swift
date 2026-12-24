import SwiftData

@MainActor
final class PersistenceController {
    static let shared = PersistenceController()
    let container: ModelContainer
    let context: ModelContext

    private init() {
        do {
            container = try ModelContainer(for: MedicationPlan.self, MedicationLog.self)
            context = container.mainContext
        } catch {
            fatalError(
                "Failed to initialize SwiftData: \(error)"
            )
        }
    }
}
