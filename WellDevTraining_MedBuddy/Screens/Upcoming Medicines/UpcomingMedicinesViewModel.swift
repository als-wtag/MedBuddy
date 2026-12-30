import Foundation

@MainActor
final class UpcomingMedicinesViewModel {
    private let dashboardViewModel: DashboardViewModel

    init(dashboardViewModel: DashboardViewModel) {
        self.dashboardViewModel = dashboardViewModel
    }

    func getUpcomingMedicines() -> [DashboardGroup] {
        guard let dashboardData = dashboardViewModel.dashboardData else {
            return []
        }
        var groups = [DashboardGroup]()
        if let upNext = dashboardData.upNext {
            groups.append(
                DashboardGroup(
                    title: "Up Next",
                    occurrences: [upNext]
                )
            )
        }
        groups.append(contentsOf: dashboardData.upcomingGroups)
        return groups
    }

    func getPastMedicines() -> [MedicationLog] {
        return []
    }
}
