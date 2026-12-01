import UIKit

class UpcomingMedicinesViewController: UIViewController {
    private let upcomingMedicines = UpcomingMedicinesView(inludeNavigationControls: false)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupUpcomingMedicines()
    }
    
    private func setupView() {
        title = "Upcoming Medicines"
        view.backgroundColor = .systemBackground
    }
    
    private func addSubviews() {
        view.addSubview(upcomingMedicines)
    }
    
    private func setupUpcomingMedicines() {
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
        
        upcomingMedicines.configureSections(sections: sections)
        upcomingMedicines.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            upcomingMedicines.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            upcomingMedicines.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),
            upcomingMedicines.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor
            ),
            upcomingMedicines.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor
            )
        ])
    }
}
