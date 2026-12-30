import UIKit

class UpcomingMedicinesViewController: UIViewController {
    private let upcomingMedicinesCard = UpcomingMedicinesView(showHeaderStack: false)
    private let dashboardViewModel = DashboardViewModel()
    private lazy var upcomingMedicinesViewModel = UpcomingMedicinesViewModel(dashboardViewModel: dashboardViewModel)
    
    let dashBoardData: DashboardData?
    
    init(data: DashboardData? = nil) {
        self.dashBoardData = data
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        populateSections()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupUpcomingMedicinesCard()
    }
    
    private func populateSections() {
        var sections = [Section]()
        let upcomingGroups = upcomingMedicinesViewModel.getUpcomingMedicines()
        for group in upcomingGroups {
            let items = group.occurrences.map {
                MedicationLog(reminder: $0.reminder, scheduledDate: $0.scheduledTime)
            }
            let imageName = group.title == String(localized: "Up Next") ? "sun.max" : "calendar.badge.clock"
            sections.append(
                Section(
                    title: group.title,
                    image: UIImage(systemName: imageName),
                    items: items
                )
            )
        }

        let pastMedicines = upcomingMedicinesViewModel.getPastMedicines()
        if !pastMedicines.isEmpty {
            sections.append(
                Section(
                    title: String(localized: "Past"),
                    image: UIImage(systemName: "calendar.badge.clock"),
                    items: pastMedicines
                )
            )
        }
        upcomingMedicinesCard.configureSections(sections: sections)
    }

    private func setupView() {
        title = String(localized: "Upcoming Medicines")
        view.backgroundColor = .medbuddySecondaryCardBackground
    }
    
    private func addSubviews() {
        view.addSubview(upcomingMedicinesCard)
    }
    
    private func setupUpcomingMedicinesCard() {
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
