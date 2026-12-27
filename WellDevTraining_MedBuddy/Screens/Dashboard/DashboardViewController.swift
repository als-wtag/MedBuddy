import UIKit

class DashboardViewController: UIViewController {
    private let greetingCard = DashboardGreetingView()
    private let upNextCard = UpNextCardView()
    private let upcomingMedicinesCard = UpcomingMedicinesView()
    private let gradientBackgroundView = BlueWhiteGradientView()
    private let dashboardViewModel = DashboardViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackgroundGradient()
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
            text: "Hello, Minhaj",
            todaysMedicationRemaining: dashboardViewModel.dashboardData?.todaysMedicationRemaining ?? 0,
            notificationCount: 2,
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
        var sections = [Section]()
        
        if let groups = dashboardViewModel.dashboardData?.upcomingGroups {
            for group in groups {
                var items: [MedicationLog] = []
                for occurrence in group.occurrences {
                    items.append(MedicationLog(reminder: occurrence.reminder, scheduledDate: occurrence.scheduledTime))
                }
                sections.append(Section(title: group.id, image: UIImage(systemName: "calendar.badge.clock"), items: items))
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
        tabBarController?.selectedIndex = ScreenTabs.profile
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
        if let upNext = dashboardViewModel.dashboardData?.upNext {
            if let nextOcc = DashboardService.shared.nextOccurrence(for: upNext.reminder, logs: upNext.reminder.logs) {
                dashboardViewModel.takeNow(nextOcc)
                refreshDashboardState(animated: true)
            }
        }
    }
    
    @objc private func didTakeSkip() {
        if let upNext = dashboardViewModel.dashboardData?.upNext {
            if let nextOcc = DashboardService.shared.nextOccurrence(for: upNext.reminder, logs: upNext.reminder.logs) {
                dashboardViewModel.skipThisTime(nextOcc)
                refreshDashboardState(animated: true)
            }
        }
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

    private func setupBackgroundGradient() {
        gradientBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        view.insertSubview(gradientBackgroundView, at: 0)
        NSLayoutConstraint.activate([
            gradientBackgroundView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),
            gradientBackgroundView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),
            gradientBackgroundView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            gradientBackgroundView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
        ])
    }

    @objc func didTapSeeAll() {
        navigationController?.pushViewController(
            UpcomingMedicinesViewController(data: self.dashboardViewModel.dashboardData),
            animated: true
        )
    }
}
