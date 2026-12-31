import Foundation

@MainActor
protocol DashboardServiceProtocol {
    var userProfileService: UserProfileServiceProtocol { get }
    var userNotificationService: UserNotificationServiceProtocol { get }
    func getDashboardData(plans: [MedicationPlan], logs: [MedicationLog]) -> DashboardData
    func nextOccurrence(for reminder: ReminderItem, logs: [MedicationLog]) -> DashboardOccurrence?
    func getOverdueOccurrences(reminders: [ReminderItem], logs: [MedicationLog]) -> [DashboardOccurrence]
}

@MainActor
class DashboardService: DashboardServiceProtocol {
    let userProfileService: UserProfileServiceProtocol
    let userNotificationService: UserNotificationServiceProtocol
    
    static let shared = DashboardService()
    private let calendar: Calendar
    private let maxLookAheadDays = 365

    init(
        userProfileService: UserProfileServiceProtocol? = nil,
        userNotificationService: UserNotificationServiceProtocol? = nil,
        calendar: Calendar = .current
    ) {
        self.calendar = calendar
        self.userProfileService = userProfileService ?? UserProfileService.shared
        self.userNotificationService = userNotificationService ?? UserNotificationService.shared
    }

    func getDashboardData(plans: [MedicationPlan], logs: [MedicationLog]) -> DashboardData {
        let now = Date()
        let activePlanReminders = plans
            .filter { $0.isActive }
            .flatMap { $0.reminders }
            .filter { $0.isReminderEnabled }

        let nextUnresolvedOccurrences = activePlanReminders.compactMap { reminder in
            nextOccurrence(
                for: reminder,
                logs: logs
            )
        }
        .sorted {
            $0.scheduledTime < $1.scheduledTime
        }

        var upNextOccurrence: DashboardOccurrence? = nil
        var upcomingOccurrences = nextUnresolvedOccurrences
        
        let todayCounts = getTodayMedicationCounts(reminders: activePlanReminders, logs: logs)
        
        if let firstOccurrence = nextUnresolvedOccurrences.first, calendar.isDate(
            firstOccurrence.scheduledTime, inSameDayAs: now) {
            upNextOccurrence = firstOccurrence
            upcomingOccurrences = Array(upcomingOccurrences.dropFirst())
        }
        
        let groups = groupUpcomingOccurrences(
            upcomingOccurrences,
            now: now
        )

        return DashboardData(
            todaysMedicationCount: todayCounts.total,
            todaysMedicationRemaining: todayCounts.remaining,
            userProfile: userProfileService.getUserInfo(),
            notifications: userNotificationService.getAllUserNotifications(),
            upNext: upNextOccurrence,
            upcomingGroups: groups
        )
    }

    func nextOccurrence(for reminder: ReminderItem, logs: [MedicationLog]) -> DashboardOccurrence? {
        let schedule = reminder.schedule
        let today = calendar.startOfDay(for: Date())
        let startDay = calendar.startOfDay(for: schedule.startDate)
        let firstDay = max(today, startDay)

        let endDay = schedule.endDate.map {
            calendar.startOfDay(for: $0)
        }

        for offset in 0...maxLookAheadDays {
            guard let targetDay = calendar.date(
                byAdding: .day,
                value: offset,
                to: firstDay
            ) else {
                continue
            }

            if let endDay, targetDay > endDay {
                return nil
            }

            let weekday = calendar.component(
                .weekday,
                from: targetDay
            )

            guard schedule.weekdays.contains(where: {
                $0.rawValue == weekday
            }) else {
                continue
            }

            guard let occurrenceDate = calendar.date(
                bySettingHour: schedule.hour,
                minute: schedule.minute,
                second: 0,
                of: targetDay
            ) else {
                continue
            }

            guard occurrenceDate >= startDay else {
                continue
            }

            let isResolved = logs.contains { log in
                guard log.reminder.id == reminder.id else {
                    return false
                }

                guard calendar.isDate(
                    log.scheduledDate,
                    equalTo: occurrenceDate,
                    toGranularity: .minute
                ) else {
                    return false
                }

                return [.taken, .skipped, .missed].contains(
                    log.status
                )
            }

            if isResolved { continue }

            return DashboardOccurrence(
                reminder: reminder,
                scheduledTime: occurrenceDate
            )
        }
        return nil
    }
    
    
    private func getTodayMedicationCounts(reminders: [ReminderItem], logs: [MedicationLog]) -> (total: Int, remaining: Int) {
        let today = calendar.startOfDay(for: Date())

        var total = 0
        var remaining = 0

        for reminder in reminders {
            let schedule = reminder.schedule
            let startDay = calendar.startOfDay(for: schedule.startDate)
            guard today >= startDay else { continue }

            if let endDate = schedule.endDate {
                let endDay = calendar.startOfDay(for: endDate)
                guard today <= endDay else {
                    continue
                }
            }

            let weekday = calendar.component(.weekday, from: today)
            guard schedule.weekdays.contains(where: {
                $0.rawValue == weekday
            }) else {
                continue
            }

            guard let occurrenceDate = calendar.date(
                bySettingHour: schedule.hour,
                minute: schedule.minute,
                second: 0,
                of: today
            ), occurrenceDate >= schedule.startDate else {
                continue
            }
            
            total += 1

            let isResolved = logs.contains { log in
                guard log.reminder.id == reminder.id else {
                    return false
                }
                guard calendar.isDate(
                    log.scheduledDate,
                    equalTo: occurrenceDate,
                    toGranularity: .minute
                ) else {
                    return false
                }
                return [.taken, .skipped, .missed].contains(log.status)
            }

            if !isResolved {
                remaining += 1
            }
        }

        return (total, remaining)
    }
    
    func getOverdueOccurrences(reminders: [ReminderItem], logs: [MedicationLog]) -> [DashboardOccurrence] {
        reminders.flatMap { reminder -> [DashboardOccurrence] in
            let now = Date()
            let schedule = reminder.schedule

            let startDay = calendar.startOfDay(
                for: schedule.startDate
            )

            let today = calendar.startOfDay(for: Date())

            let endDay = schedule.endDate.map {
                calendar.startOfDay(for: $0)
            }

            let dayCount = calendar.dateComponents(
                [.day],
                from: startDay,
                to: today
            ).day ?? 0

            guard dayCount >= 0 else {
                return []
            }

            return (0...dayCount).compactMap { offset in

                guard let targetDay = calendar.date(
                    byAdding: .day,
                    value: offset,
                    to: startDay
                ) else {
                    return nil
                }

                if let endDay, targetDay > endDay {
                    return nil
                }

                let weekday = calendar.component(
                    .weekday,
                    from: targetDay
                )

                guard schedule.weekdays.contains(where: {
                    $0.rawValue == weekday
                }) else {
                    return nil
                }

                guard let occurrenceDate = calendar.date(
                    bySettingHour: schedule.hour,
                    minute: schedule.minute,
                    second: 0,
                    of: targetDay
                ) else {
                    return nil
                }

                guard occurrenceDate >= schedule.startDate, occurrenceDate <= now else {
                    return nil
                }

                let isResolved = logs.contains { log in
                    log.reminder.id == reminder.id &&
                    calendar.isDate(
                        log.scheduledDate,
                        equalTo: occurrenceDate,
                        toGranularity: .minute
                    ) &&
                    [.taken, .skipped, .missed].contains(
                        log.status
                    )
                }

                guard !isResolved else {
                    return nil
                }

                return DashboardOccurrence(
                    reminder: reminder,
                    scheduledTime: occurrenceDate
                )
            }
        }
        .sorted {
            $0.scheduledTime < $1.scheduledTime
        }
    }

    private func groupUpcomingOccurrences(
        _ occurrences: [DashboardOccurrence],
        now: Date
    ) -> [DashboardGroup] {

        let today = calendar.startOfDay(for: now)

        let futureOccurrences = occurrences.filter {
            $0.scheduledTime > now
        }

        let grouped = Dictionary(
            grouping: futureOccurrences
        ) {
            calendar.startOfDay(for: $0.scheduledTime)
        }

        let sortedDates = grouped.keys.sorted()

        return sortedDates.prefix(2).compactMap { date in

            guard let items = grouped[date] else {
                return nil
            }

            let dayDifference = calendar.dateComponents(
                [.day],
                from: today,
                to: date
            ).day ?? 0

            let title: String

            switch dayDifference {
            case 0:
                title = "Later Today"
            case 1:
                title = "Tomorrow"
            default:
                title = "In \(dayDifference) Days"
            }

            return DashboardGroup(
                title: title,
                occurrences: items.sorted {
                    $0.scheduledTime < $1.scheduledTime
                }
            )
        }
    }
}
