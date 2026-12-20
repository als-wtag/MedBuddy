import UIKit

class UpcomingMedicinesViewController: UIViewController {
    private let upcomingMedicinesCard = UpcomingMedicinesView(showHeaderStack: false)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupUpcomingMedicinesCard()
    }
    
    private func setupView() {
        title = "Upcoming Medicines"
        view.backgroundColor = .systemBackground
    }
    
    private func addSubviews() {
        view.addSubview(upcomingMedicinesCard)
    }
    
    private func setupUpcomingMedicinesCard() {
        let sections = [
            Section(
                title: "Up Next",
                image: UIImage(systemName: "pills"),
                items: ["Metroformin 500mg"]
            ),
            Section(
                title: "Later Today",
                image: UIImage(systemName: "sun.righthalf.filled"),
                items: ["Napa"]
            ),
            Section(
                title: "Tomorrow",
                image: UIImage(systemName: "calendar.badge.clock"),
                items: ["Ace", "Sergel"]
            )
        ]
        
        upcomingMedicinesCard.configureSections(sections: sections)
        upcomingMedicinesCard.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            upcomingMedicinesCard.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            upcomingMedicinesCard.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),
            upcomingMedicinesCard.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor
            ),
            upcomingMedicinesCard.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor
            )
        ])
    }
}
