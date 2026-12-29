import Foundation
import UIKit

class AddMedicineViewController: UIViewController {
    private let medicinesViewModel = MedicinesViewModel()
    private let medicineSearchBar = UISearchBar()
    private let medicineTable = UITableView()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)
    private let manualEntryActionPanel = UIView()
    let manualEntryButton = FilledButton()
    var onReminderItemSaved: ((ReminderItem) -> ())?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupLoadingIndicator()
        setupMedicineSearchBar()
        setupMedicineTable()
        loadMedicines()
        setupManualEntryButton()
        setupManualEntryActionPanel()
    }

    private func setupView() {
        view.backgroundColor = .medbuddyPrimaryBackground
        title = "Select from database"
    }

    @objc private func didTapClose() {
        dismiss(animated: true)
    }

    private func addSubviews() {
        view.addSubview(medicineSearchBar)
        view.addSubview(medicineTable)
        view.addSubview(manualEntryButton)
        view.addSubview(manualEntryActionPanel)
    }

    private func setupMedicineSearchBar() {
        medicineSearchBar.backgroundColor = .clear
        medicineSearchBar.delegate = self
        medicineSearchBar.placeholder = "Search medicines..."
        medicineSearchBar.searchBarStyle = .minimal
        medicineSearchBar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineSearchBar.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            medicineSearchBar.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicineSearchBar.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
        ])
    }

    private func setupLoadingIndicator() {
        loadingIndicator.hidesWhenStopped = true
        let loadingItem = UIBarButtonItem(customView: loadingIndicator)
        let closeButton = UIBarButtonItem(
            barButtonSystemItem: .close,
            target: self,
            action: #selector(didTapClose)
        )
        navigationItem.rightBarButtonItems = [closeButton, loadingItem]
    }

    private func setupMedicineTable() {
        medicineTable.backgroundColor = .clear
        medicineTable.dataSource = self
        medicineTable.delegate = self
        medicineTable.rowHeight = Constants.Height.ht80
        medicineTable.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            medicineTable.topAnchor.constraint(
                equalTo: medicineSearchBar.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            medicineTable.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicineTable.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            medicineTable.bottomAnchor.constraint(
                equalTo: manualEntryActionPanel.topAnchor
            ),
        ])
        medicinesViewModel.onResultsReset = { @MainActor [weak self] in
            self?.medicineTable.reloadData()
        }
        medicineTable.register(MedicineTableViewCell.self,forCellReuseIdentifier: MedicineTableViewCell.identifier)
    }

    func getDividerLine() -> UIView {
        let divider = UIView()
        divider.translatesAutoresizingMaskIntoConstraints = false
        divider.backgroundColor = .separator
        NSLayoutConstraint.activate([
            divider.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht2
            )
        ])
        return divider
    }
    
    private func setupManualEntryButton() {
        manualEntryButton.configure(title: "Enter Manually", systemImageName: "pencil")
        manualEntryButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            manualEntryButton.leadingAnchor.constraint(
                equalTo: manualEntryActionPanel.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            manualEntryButton.trailingAnchor.constraint(
                equalTo: manualEntryActionPanel.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            manualEntryButton.bottomAnchor.constraint(
                equalTo: manualEntryActionPanel.bottomAnchor,
                constant: -Constants.Padding.pd12
            ),

        ])
        manualEntryButton.addTarget(
            self,
            action: #selector(didTapManualEntry),
            for: .touchUpInside
        )
    }
    
    private func setupManualEntryActionPanel() {
        let separatorLine = UIStackView()
        manualEntryActionPanel.translatesAutoresizingMaskIntoConstraints = false
        manualEntryActionPanel.backgroundColor = .medbuddySecondaryButtonBackground
        NSLayoutConstraint.activate([
            manualEntryActionPanel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            manualEntryActionPanel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            manualEntryActionPanel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            manualEntryActionPanel.heightAnchor.constraint(equalToConstant: Constants.Height.ht100),
        ])
        manualEntryActionPanel.addSubview(separatorLine)
        manualEntryActionPanel.addSubview(manualEntryButton)
        separatorLine.translatesAutoresizingMaskIntoConstraints = false
        separatorLine.axis = .horizontal
        separatorLine.distribution = .fill
        separatorLine.alignment = .center
        separatorLine.spacing = Constants.Padding.pd12

        let leftLine = getDividerLine()
        let rightLine = getDividerLine()

        let separatorLabel = UILabel()
        separatorLabel.text = "Can't find your medicine?"
        separatorLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft16)
        separatorLabel.textAlignment = .center
        separatorLabel.translatesAutoresizingMaskIntoConstraints = false

        separatorLine.addArrangedSubview(leftLine)
        separatorLine.addArrangedSubview(separatorLabel)
        separatorLine.addArrangedSubview(rightLine)

        NSLayoutConstraint.activate([
            separatorLine.leadingAnchor.constraint(
                equalTo: manualEntryActionPanel.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            separatorLine.trailingAnchor.constraint(
                equalTo: manualEntryActionPanel.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            separatorLine.bottomAnchor.constraint(
                equalTo: manualEntryButton.topAnchor,
                constant: -Constants.Padding.pd12
            ),
            leftLine.widthAnchor.constraint(equalTo: rightLine.widthAnchor),
        ])
    }

    @objc func didTapManualEntry() {
        let medicineFormViewController = MedicineFormViewController()

        medicineFormViewController.onTapNext = { [weak self] medicine in
            
            let finalizeSchedulingViewController = FinalizeSchedulingViewController(medicineInfo: medicine)
            
            finalizeSchedulingViewController.onReminderSaved = { [weak self] reminderItem in
                self?.onReminderItemSaved?(reminderItem)
                self?.navigationController?.dismiss(animated: true)
            }
            
            self?.navigationController?.pushViewController(
                finalizeSchedulingViewController,
                animated: true
            )
        }
        navigationController?.pushViewController(
            medicineFormViewController,
            animated: true
        )
    }

    private func loadMedicines() {
        self.loadingIndicator.startAnimating()
        medicinesViewModel.fetchCompletion = {
            Task { @MainActor in
                self.medicineTable.reloadData()
                self.loadingIndicator.stopAnimating()
            }
        }
        medicinesViewModel.fetchMedicines()
    }
}

extension AddMedicineViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return medicinesViewModel.medicines.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        guard indexPath.row < medicinesViewModel.medicines.count else {
            return UITableViewCell()
        }

        guard let cell = tableView.dequeueReusableCell(withIdentifier: MedicineTableViewCell.identifier, for: indexPath) as? MedicineTableViewCell else {
            return UITableViewCell()
        }
        let medicineBrandName = medicinesViewModel.medicines[indexPath.row].brandName
        let medicineGenericName = medicinesViewModel.medicines[indexPath.row].genericName
        let medicineStrength = medicinesViewModel.medicines[indexPath.row].strength
        let medicineDosageForm = medicinesViewModel.medicines[indexPath.row].dosageForm
        let medicineIconImageText: String = IconsProvider.getMedicineIconImageText(dosageType: medicineDosageForm)
        let compressedGenericName = medicinesViewModel.compressGenericName(medicineGenericName,maxLength: 20)
        cell.configure(
            brandName: medicineBrandName,
            genericName: compressedGenericName,
            strength: medicineStrength,
            scheduleInfo: nil,
            imageText: medicineIconImageText
        )
        return cell
    }
}

extension AddMedicineViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let medicine = MedicineSummary(from: medicinesViewModel.medicines[indexPath.row])
        let finalizeSchedulingViewController = FinalizeSchedulingViewController(medicineInfo: medicine)
        
        finalizeSchedulingViewController.onReminderSaved = { [weak self] reminderItem in
            self?.onReminderItemSaved?(reminderItem)
            self?.navigationController?.dismiss(animated: true)
        }
        navigationController?.pushViewController(finalizeSchedulingViewController, animated: true)
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func tableView(
        _ tableView: UITableView,
        willDisplay cell: UITableViewCell,
        forRowAt indexPath: IndexPath
    ) {
        guard indexPath.row < medicinesViewModel.medicines.count else {
            return
        }

        let threshold = 5
        if indexPath.row >= medicinesViewModel.medicines.count - threshold {
            medicinesViewModel.fetchNextPage()
        }
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let detailsAction = UIContextualAction(style: .normal, title: "Details") { [weak self] (action, view, completionHandler) in
            guard let self else { return }
            let medicine = self.medicinesViewModel.medicines[indexPath.row]
            Task {
                guard let generic = await self.medicinesViewModel.fetchGenericByName(genericName: medicine.genericName ?? "") else { return }
                self.navigationController?.present(
                    MedicineDetailsViewController(medicine: medicine, generic: generic),
                    animated: true
                )
            }
            completionHandler(true)
        }
        detailsAction.image = UIImage(systemName: "info.circle")
        let configuration = UISwipeActionsConfiguration(actions: [detailsAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}

extension AddMedicineViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        medicinesViewModel.searchMedicines(brandName: searchText)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBar.resignFirstResponder()
        searchBar.setShowsCancelButton(false, animated: true)
        medicinesViewModel.fetchMedicines()
    }

    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.setShowsCancelButton(true, animated: true)
    }
}
