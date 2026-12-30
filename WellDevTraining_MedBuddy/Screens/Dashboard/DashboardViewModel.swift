import Foundation

@MainActor
final class DashboardViewModel {
    private(set) var dashboardData: DashboardData?

    init() {
        refreshDashboard()
    }
    
    func getUserInfo() -> UserProfile {
        let user = UserProfile(firstName: "Sarowar", lastName: "Minhaj")
        return user
    }
    
    func getUserNotifications() -> [UserNotification] {
        return [
            UserNotification(title: "Medication missed", message: "You missed Sergel 20mg scheduled for 9:00AM", type: .medicationMissed),
            UserNotification(title: "Medication plan created", message: "Your \"Daily Vitamins\" plan is now active.", type: .planCreated)
        ]
    }

    func refreshDashboard() {
        let calendar = Calendar.current
        let now = Date()
        let today = calendar.startOfDay(for: now)

        func makeDate(daysFromToday: Int, hour: Int, minute: Int) -> Date {
            let day = calendar.date(
                byAdding: .day,
                value: daysFromToday,
                to: today
            )!

            return calendar.date(
                bySettingHour: hour,
                minute: minute,
                second: 0,
                of: day
            )!
        }

        let mockMedicines: [(String, String, String, String, Int, Int, Int)] = [
            ("Seclo", "Omeprazole", "20 mg", "1 capsule", 8, 30, 0),
            ("Napa", "Paracetamol", "500 mg", "1 tablet", 16, 0, 0),
            ("Vitamin D3", "Cholecalciferol", "1000 IU", "1 capsule", 9, 0, 1),
            ("Metformin", "Metformin", "500 mg", "1 tablet", 20, 0, 1),
            ("Calcium-D", "Calcium + Vitamin D3", "500 mg", "1 tablet", 9, 0, 2)
        ]

        let reminders: [ReminderItem] = mockMedicines.map { item in
            let scheduledDate = makeDate(
                daysFromToday: item.6,
                hour: item.4,
                minute: item.5
            )

            let medicine = MedicineSummary(
                brandName: item.0,
                genericName: item.1,
                dosageForm: item.0 == "Seclo" || item.0 == "Vitamin D3"
                ? "Capsule"
                : "Tablet",
                strength: item.2
            )

            let schedule = MedicationSchedule(
                startDate: today,
                weekdays: Weekday.allCases,
                hour: calendar.component(.hour, from: scheduledDate),
                minute: calendar.component(.minute, from: scheduledDate)
            )

            return ReminderItem(
                medicine: medicine,
                dosage: item.3,
                schedule: schedule,
                isReminderEnabled: true
            )
        }

        let occurrences = zip(reminders, mockMedicines).map { reminder, item in
            DashboardOccurrence(
                reminder: reminder,
                scheduledTime: makeDate(
                    daysFromToday: item.6,
                    hour: item.4,
                    minute: item.5
                )
            )
        }

        let todayOccurrences = occurrences.filter {
            calendar.isDate($0.scheduledTime, inSameDayAs: now)
        }

        let upcomingGroups = [
            DashboardGroup(
                title: String(localized: "Later Today"),
                occurrences: todayOccurrences.filter {
                    calendar.component(.hour, from: $0.scheduledTime) >= 12
                }
            ),
            DashboardGroup(
                title: String(localized: "Tomorrow"),
                occurrences: occurrences.filter {
                    calendar.isDate(
                        $0.scheduledTime,
                        inSameDayAs: calendar.date(byAdding: .day, value: 1, to: now)!
                    )
                }
            ),
            DashboardGroup(
                title: "In 2 Days",
                occurrences: occurrences.filter {
                    calendar.isDate(
                        $0.scheduledTime,
                        inSameDayAs: calendar.date(byAdding: .day, value: 2, to: now)!
                    )
                }
            )
        ].filter { !$0.occurrences.isEmpty }
        
        
        let user = getUserInfo()
        let notifications = getUserNotifications()

        dashboardData = DashboardData(
            todaysMedicationCount: todayOccurrences.count,
            todaysMedicationRemaining: todayOccurrences.count,
            userProfile: user,
            notifications: notifications,
            upNext: todayOccurrences.first(where: {
                $0.scheduledTime > now
            }),
            upcomingGroups: upcomingGroups
        )
    }
    
    func recordReminderAction(_ occurrence: DashboardOccurrence, action: MedicationLogStatus) {
        
    }
}
