import UIKit

class DashboardViewController: UIViewController {
    private let greetingCard = DashboardGreetingView()
    private let upNextCard = UpNextCardView()
    private let upcomingMedicinesCard = UpcomingMedicinesView()
    private let gradientBackgroundView = BlueWhiteGradientView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackgroundGradient()
        addSubviews()
        setupGreetingCard()
        setupUpNextCard()
        setupUpcomingMedicineCard()
    }

    private func addSubviews() {
        view.addSubview(greetingCard)
        view.addSubview(upNextCard)
        view.addSubview(upcomingMedicinesCard)
    }
    
    @objc func didTapProfile() {
        tabBarController?.selectedIndex = 3
    }

    private func setupGreetingCard() {
        greetingCard.configure(text: "Hello, Minhaj", notificationCount: 2,
                               profileTapAction: UITapGestureRecognizer(target: self, action: #selector(didTapProfile)))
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
    }

    private func setupUpcomingMedicineCard() {
        let sections = [
            Section(
                title: "Later Today",
                image: UIImage(systemName: "sun.righthalf.filled"),
                items: ["Etorix"]
            ),
            Section(
                title: "Tomorrow",
                image: UIImage(systemName: "calendar.badge.clock"),
                items: ["Ace XR", "Sergel"]
            ),
        ]
        upcomingMedicinesCard.configureSections(sections: sections)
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
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: 0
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
            UpcomingMedicinesViewController(),
            animated: true
        )
    }
}
