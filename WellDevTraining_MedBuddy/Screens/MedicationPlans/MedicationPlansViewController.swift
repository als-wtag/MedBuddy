import UIKit

class MedicationPlansViewController: UIViewController {
    private let medicationPlansViewModel = MedicationsPlansViewModel()
    private let plansTable = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        AppBackgroundView.setupBackground(for: self.view)
        setupView()
        addSubviews()
        setupPlansTable()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        medicationPlansViewModel.loadMedicationPlans()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.title = "Medication Plans"
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { index in
            self.didTapAddPlanButton(mode: .new, index: nil)
        })
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.largeTitleTextAttributes = [
            .font: UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft34),
            .foregroundColor: UIColor.label,
        ]
        appearance.titleTextAttributes = [
            .font: UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft17),
            .foregroundColor: UIColor.label,
        ]
        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
        navigationItem.compactAppearance = appearance
    }
    private func addSubviews() {
        view.addSubview(plansTable)
    }
    
    func didTapAddPlanButton(mode: EditingMode, index: Int?) {
        var newPlanViewController = NewPlanViewController()
        
        if mode == .update, let index {
            let selectedPlan = medicationPlansViewModel.plans[index]
            newPlanViewController = NewPlanViewController(editingMode: .update, plan: selectedPlan)
        }

        newPlanViewController.onPlanSave = { [weak self] plan in
            guard let self else { return }
            
            if mode == .update, let index {
                self.medicationPlansViewModel.updatePlan(at: index, with: plan)
            } else {
                self.medicationPlansViewModel.insertPlan(plan: plan)
            }

            if plan.isActive {
                self.updateActivePlan(mode: mode, index: index)
            }
            Task {@MainActor in
                self.plansTable.reloadData()
            }
            self.navigationController?.popViewController(animated: true)
        }
        navigationController?.pushViewController(newPlanViewController, animated: true)
    }
    
    private func setupPlansTable() {
        plansTable.backgroundColor = .clear
        plansTable.dataSource = self
        plansTable.delegate = self
        plansTable.rowHeight = Constants.Height.ht80
        plansTable.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            plansTable.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: Constants.Padding.pd12
            ),
            plansTable.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            plansTable.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            plansTable.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd10
            ),
        ])
    }
    
    private func updateActivePlan(mode: EditingMode, index: Int?) {
        var targetIndex = medicationPlansViewModel.plans.count - 1
        if mode == .update, let index {
            targetIndex = index
        }
        for i in 0..<medicationPlansViewModel.plans.count {
            if i != targetIndex {
                medicationPlansViewModel.plans[i].isActive = false
            }
        }
    }
}

extension MedicationPlansViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return medicationPlansViewModel.plans.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        let cell = UITableViewCell()
        let contents = PlanRowView()
        
        cell.contentView.addSubview(contents)
        NSLayoutConstraint.activate([
            contents.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor),
            contents.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor),
            contents.topAnchor.constraint(equalTo: cell.contentView.topAnchor),
            contents.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor)
        ])
        let medicinesCount = medicationPlansViewModel.plans[indexPath.row].reminders.count
        contents.configure(
            title: medicationPlansViewModel.plans[indexPath.row].title,
            subTitle: "\(medicinesCount) medicine\(medicinesCount != 1 ? "s" : "")",
            isActive: medicationPlansViewModel.plans[indexPath.row].isActive,
            imageText: "capsuleJar"
        )
        cell.accessoryType = .disclosureIndicator
        return cell
    }
}

extension MedicationPlansViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        didTapAddPlanButton(mode: .update, index: indexPath.row)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] (action, view, completionHandler) in
            self?.medicationPlansViewModel.removePlan(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            completionHandler(true)
        }
        deleteAction.image = UIImage(systemName: "trash")
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}
