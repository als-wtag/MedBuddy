import UIKit

class UpcomingMedicinesViewController: UIViewController {
    private let upcomingMedicinesCard = UpcomingMedicinesView(showHeaderStack: false)
    let upcomingMedicinesViewModel = UpcomingMedicinesViewModel()
    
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
        guard let dashBoardData else {
            return
        }

        if let upNextReminder = dashBoardData.upNext?.reminder {
            if let nextOcc = DashboardService.shared.nextOccurrence(for: upNextReminder, logs: upNextReminder.logs) {
                let log = MedicationLog(reminder: upNextReminder, scheduledDate: nextOcc.scheduledTime)
                sections.append(Section(title: "Up Next", image: UIImage(systemName: "sun.max"), items: [log]))
                
            }
        }
        
        for group in dashBoardData.upcomingGroups {
            var items: [MedicationLog] = []
            for occurrence in group.occurrences {
                items.append(MedicationLog(reminder: occurrence.reminder, scheduledDate: occurrence.scheduledTime))
            }
            sections.append(Section(title: group.id, image: UIImage(systemName: "calendar.badge.clock"), items: items))
        }
        
        upcomingMedicinesViewModel.loadPastMedicines()
        let pastMedicines = upcomingMedicinesViewModel.pastMedicines
        var items: [MedicationLog] = []
        for medicine in pastMedicines {
            items.append(medicine)
        }
        
        if !items.isEmpty {
            sections.append(Section(title: "Past", image: UIImage(systemName: "calendar.badge.clock"), items: items))
        }
        
        upcomingMedicinesCard.configureSections(sections: sections)
    }
    
    private func setupView() {
        title = "Upcoming Medicines"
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
