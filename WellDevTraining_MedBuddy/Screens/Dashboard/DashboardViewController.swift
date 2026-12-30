import UIKit

enum TabBarScreen {
    static let home = 0
    static let medicines = 1
    static let plans = 2
    static let calendar = 3
    static let profile = 4
}

class DashboardViewController: UIViewController {
    private let greetingCard = DashboardGreetingView()
    private let upNextCard = UpNextCardView()
    private let upcomingMedicinesCard = UpcomingMedicinesView()
    private let dashboardViewModel = DashboardViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .secondarySystemBackground
        addSubviews()
        setupGreetingCard()
        setupUpNextCard()
        setupUpcomingMedicineCard()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshDashboardState(animated: false)
    }
    
    private func populateGreetingCard() {
        greetingCard.configure(
            userProfile: dashboardViewModel.dashboardData?.userProfile,
            todaysMedicationRemaining: dashboardViewModel.dashboardData?.todaysMedicationRemaining ?? 0,
            notificationCount: dashboardViewModel.dashboardData?.notifications.filter { !$0.isRead }.count ?? 0,
            profileTapAction: UITapGestureRecognizer(
                target: self,
                action: #selector(didTapProfile)
            )
        )
    }
    
    private func populateUpNextCard(animated: Bool = false) {
        if let dashboardData = dashboardViewModel.dashboardData, let upNext = dashboardData.upNext {
            upNextCard.configure(
                brandName: upNext.reminder.medicine.brandName,
                genericName: upNext.reminder.medicine.genericName,
                strength: upNext.reminder.medicine.strength,
                dosage: upNext.reminder.dosage,
                timeStr: formatTimeString(for: upNext.reminder),
                todaysProgressStr: "\(dashboardData.todaysMedicationCount - dashboardData.todaysMedicationRemaining + 1) of \(dashboardData.todaysMedicationCount)",
                animated: animated
            )
        } else {
            upNextCard.setEmptyState(animated: animated)
        }
    }
    
    private func populateUpcomingMedicinesCard() {
        var sections = [TableSection]()
        
        if let groups = dashboardViewModel.dashboardData?.upcomingGroups {
            for group in groups {
                var items: [MedicationLog] = []
                for occurrence in group.occurrences {
                    items.append(MedicationLog(reminder: occurrence.reminder, scheduledDate: occurrence.scheduledTime))
                }
                sections.append(TableSection(title: group.id, image: UIImage(systemName: "calendar.badge.clock"), items: items))
            }
        }
        upcomingMedicinesCard.configureSections(sections: sections)
    }

    private func addSubviews() {
        view.addSubview(greetingCard)
        view.addSubview(upNextCard)
        view.addSubview(upcomingMedicinesCard)
    }

    @objc func didTapProfile() {
        tabBarController?.selectedIndex = TabBarScreen.profile
    }

    private func setupGreetingCard() {
        NSLayoutConstraint.activate([
            greetingCard.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: -Constants.Padding.pd20
            ),
            greetingCard.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            greetingCard.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
        ])
    }

    private func setupUpNextCard() {
        NSLayoutConstraint.activate([
            upNextCard.topAnchor.constraint(
                equalTo: greetingCard.bottomAnchor,
                constant: Constants.Padding.pd20
            ),
            upNextCard.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            upNextCard.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
        ])
        
        upNextCard.takeNowButton.addTarget(self, action: #selector(didTapTakeNow), for: .touchUpInside)
        upNextCard.skipButton.addTarget(self, action: #selector(didTakeSkip), for: .touchUpInside)
    }
    
    func refreshDashboardState(animated: Bool = false) {
        dashboardViewModel.refreshDashboard()
        populateGreetingCard()
        populateUpNextCard(animated: animated)
        populateUpcomingMedicinesCard()
    }
    
    @objc private func didTapTakeNow() {
        guard let occurrence = dashboardViewModel.dashboardData?.upNext else {
            return
        }
        dashboardViewModel.recordReminderAction(occurrence, action: .taken)
        refreshDashboardState(animated: true)
    }
    
    @objc private func didTakeSkip() {
        guard let occurrence = dashboardViewModel.dashboardData?.upNext else {
            return
        }
        dashboardViewModel.recordReminderAction(occurrence, action: .skipped)
        refreshDashboardState(animated: true)
    }
    
    func formatTimeString(for reminderItem: ReminderItem) -> String {
        let reminderTimeString = String(
            format: "%2d:%02d%@",
            (reminderItem.schedule.hour % 12 == 0 ? 12 : reminderItem.schedule.hour % 12),
            reminderItem.schedule.minute,
            reminderItem.schedule.hour >= 12 ? "PM" : "AM"
        )
        return reminderTimeString
    }

    private func setupUpcomingMedicineCard() {
        NSLayoutConstraint.activate([
            upcomingMedicinesCard.topAnchor.constraint(
                equalTo: upNextCard.bottomAnchor,
                constant: Constants.Padding.pd10
            ),
            upcomingMedicinesCard.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            upcomingMedicinesCard.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            upcomingMedicinesCard.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),
        ])
        upcomingMedicinesCard.addTargetToSeeAll(
            target: self,
            selector: #selector(didTapSeeAll)
        )
    }

    @objc func didTapSeeAll() {
        navigationController?.pushViewController(
            UpcomingMedicinesViewController(data: self.dashboardViewModel.dashboardData),
            animated: true
        )
    }
}
