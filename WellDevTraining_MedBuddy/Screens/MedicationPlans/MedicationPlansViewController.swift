import UIKit

class MedicationPlansViewController: UIViewController {
    private let viewModel = MedicationsPlansViewModel()
    private let plansTable = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupMedicineTable()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.title = "Medication Plans"
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(didTapAddPlanButton))
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.largeTitleTextAttributes = [
            .font: UIFont.PlusJakartaSansMedium(size: 34),
            .foregroundColor: UIColor.label,
        ]
        appearance.titleTextAttributes = [
            .font: UIFont.PlusJakartaSansMedium(size: 17),
            .foregroundColor: UIColor.label,
        ]
        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
        navigationItem.compactAppearance = appearance
    }
    private func addSubviews() {
        view.addSubview(plansTable)
    }
    
    @objc func didTapAddPlanButton() {
        viewModel.plans.append(MedicationPlan(title: "Dog", isActive: false, reminders: [], prescriptionImagePath: nil))
        
        navigationController?.pushViewController(NewPlanViewController(), animated: true)
        
//        let indexPath = IndexPath(row: viewModel.plans.count - 1, section: 0)
//        plansTable.insertRows(at: [indexPath], with: .automatic)
    }
    
    private func setupMedicineTable() {
        plansTable.dataSource = self
        plansTable.delegate = self
        plansTable.rowHeight = 80
        plansTable.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            plansTable.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 12
            ),
            plansTable.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 12
            ),
            plansTable.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -12
            ),
            plansTable.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -10
            ),
        ])
    }
}

extension MedicationPlansViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return viewModel.plans.count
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
        
        contents.configure(
            title: viewModel.plans[indexPath.row].title,
            subTitle: "\(viewModel.plans[indexPath.row].reminders.count) medicines",
            isActive: viewModel.plans[indexPath.row].isActive,
            imageText: "capsule_1"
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
        didTapAddPlanButton()
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] (action, view, completionHandler) in
            self?.viewModel.plans.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            completionHandler(true)
        }
        deleteAction.image = UIImage(systemName: "trash")
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}
