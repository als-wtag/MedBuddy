import Foundation

struct DashboardOccurrence {
    let reminder: ReminderItem
    let scheduledTime: Date
}

struct DashboardGroup: Identifiable {
    let title: String
    let occurrences: [DashboardOccurrence]
    var id: String { title }
}

struct DashboardData {
    let todaysMedicationCount: Int
    let todaysMedicationRemaining: Int
    let upNext: DashboardOccurrence?
    let upcomingGroups: [DashboardGroup]
}
