import Foundation
import UIKit

enum MedicinesViewingMode: Equatable {
    case browse
    case select
}

class MedicinesViewController: UIViewController {
    private let editingMode: MedicinesViewingMode
    private let medicinesViewModel = MedicinesViewModel()
    private let medicinesSearchBar = UISearchBar()
    private let medicineTable = UITableView()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)
    private let manualEntryActionPanel = UIView()
    private let manualEntryButton = FilledButton()
    
    var onReminderItemSaved: ((ReminderItem) -> Void)?
    
    init(editingMode: MedicinesViewingMode = .browse) {
        self.editingMode = editingMode
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupLoadingIndicator()
        setupSearchBar()
        setupMedicineTable()
        if editingMode == .select {
            setupManualEntryActionPanel()
            setupManualEntryButton()
        }
        
        fetchMedicines()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        
        switch editingMode {
        case .browse:
            navigationController?.navigationBar.prefersLargeTitles = true
            navigationItem.largeTitleDisplayMode = .always
            title = String(localized: "Medicines")
            
            let appearance = UINavigationBarAppearance()
            appearance.configureWithTransparentBackground()
            appearance.largeTitleTextAttributes = [
                .font: UIFont.PlusJakartaSansMedium(
                    size: Constants.FontSize.ft34
                ),
                .foregroundColor: UIColor.label
            ]
            appearance.titleTextAttributes = [
                .font: UIFont.PlusJakartaSansMedium(
                    size: Constants.FontSize.ft17
                ),
                .foregroundColor: UIColor.label
            ]
            
            navigationItem.standardAppearance = appearance
            navigationItem.scrollEdgeAppearance = appearance
            navigationItem.compactAppearance = appearance
            
        case .select:
            navigationController?.navigationBar.prefersLargeTitles = false
            navigationItem.largeTitleDisplayMode = .never
            title = String(localized: "Select from database")
        }
    }
    
    private func addSubviews() {
        view.addSubview(medicinesSearchBar)
        view.addSubview(medicineTable)
        
        if editingMode == .select {
            view.addSubview(manualEntryActionPanel)
            manualEntryActionPanel.addSubview(manualEntryButton)
        }
    }
    
    private func setupLoadingIndicator() {
        loadingIndicator.hidesWhenStopped = true
        
        let loadingItem = UIBarButtonItem(customView: loadingIndicator)
        
        switch editingMode {
        case .browse:
            navigationItem.rightBarButtonItem = loadingItem
            
        case .select:
            let closeButton = UIBarButtonItem(
                barButtonSystemItem: .close,
                target: self,
                action: #selector(didTapClose)
            )
            
            navigationItem.rightBarButtonItems = [
                closeButton,
                loadingItem
            ]
        }
    }
    
    @objc private func didTapClose() {
        dismiss(animated: true)
    }
    
    private func setupSearchBar() {
        medicinesSearchBar.backgroundColor = .clear
        medicinesSearchBar.delegate = self
        medicinesSearchBar.placeholder = "\(String(localized: "Search medicines"))..."
        medicinesSearchBar.searchBarStyle = .minimal
        medicinesSearchBar.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            medicinesSearchBar.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            medicinesSearchBar.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicinesSearchBar.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
    }
    
    private func setupMedicineTable() {
        medicineTable.backgroundColor = .clear
        medicineTable.dataSource = self
        medicineTable.delegate = self
        medicineTable.rowHeight = Constants.Height.ht80
        medicineTable.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            medicineTable.topAnchor.constraint(
                equalTo: medicinesSearchBar.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            medicineTable.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicineTable.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
        
        if editingMode == .select {
            medicineTable.bottomAnchor.constraint(
                equalTo: manualEntryActionPanel.topAnchor
            ).isActive = true
        } else {
            medicineTable.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd10
            ).isActive = true
        }
        
        medicineTable.register(
            MedicineTableViewCell.self,
            forCellReuseIdentifier: MedicineTableViewCell.identifier
        )
        
        medicinesViewModel.onResultsReset = { @MainActor [weak self] in
            self?.medicineTable.reloadData()
        }
    }

    private func setupManualEntryActionPanel() {
        manualEntryActionPanel.translatesAutoresizingMaskIntoConstraints = false
        manualEntryActionPanel.backgroundColor = .secondarySystemBackground
        
        NSLayoutConstraint.activate([
            manualEntryActionPanel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            manualEntryActionPanel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            manualEntryActionPanel.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),
            manualEntryActionPanel.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht100
            )
        ])
        
        let separatorLine = UIStackView()
        separatorLine.translatesAutoresizingMaskIntoConstraints = false
        separatorLine.axis = .horizontal
        separatorLine.distribution = .fill
        separatorLine.alignment = .center
        separatorLine.spacing = Constants.Padding.pd12
        
        let leftLine = getDividerLine()
        let rightLine = getDividerLine()
        
        let separatorLabel = UILabel()
        separatorLabel.text = String(localized: "Can't find your medicine?")
        separatorLabel.font = UIFont.PlusJakartaSansRegular(
            size: Constants.FontSize.ft16
        )
        separatorLabel.textAlignment = .center
        
        separatorLine.addArrangedSubview(leftLine)
        separatorLine.addArrangedSubview(separatorLabel)
        separatorLine.addArrangedSubview(rightLine)
        
        manualEntryActionPanel.addSubview(separatorLine)
        
        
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
            leftLine.widthAnchor.constraint(
                equalTo: rightLine.widthAnchor
            )
        ])
        
    }
    
    private func setupManualEntryButton() {
        manualEntryButton.configure(title: String(localized: "Enter Manually"), systemImageName: "pencil")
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
            )
        ])
        manualEntryButton.addTarget(
            self,
            action: #selector(didTapManualEntry),
            for: .touchUpInside
        )
    }
    
    private func getDividerLine() -> UIView {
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
    
    @objc private func didTapManualEntry() {
        let medicineFormViewController = MedicineFormViewController()
        medicineFormViewController.onTapNext = { [weak self] medicine in
            guard let self else { return }
            let controller = FinalizeSchedulingViewController(medicineInfo: medicine)
            controller.onReminderSaved = { [weak self] reminderItem in
                self?.onReminderItemSaved?(reminderItem)
                self?.navigationController?.dismiss(animated: true)
            }
            self.navigationController?.pushViewController(
                controller,
                animated: true
            )
        }
        navigationController?.pushViewController(
            medicineFormViewController,
            animated: true
        )
    }
    
    private func fetchMedicines() {
        loadingIndicator.startAnimating()
        medicinesViewModel.fetchCompletion = { [weak self] in
            Task { @MainActor in
                self?.medicineTable.reloadData()
                self?.loadingIndicator.stopAnimating()
            }
        }
        medicinesViewModel.fetchMedicines()
    }

    private func didSelectMedicine(_ medicine: Medicine) {
        switch editingMode {
        case .browse:
            Task {
                guard let generic = await medicinesViewModel.fetchGenericByName(
                    genericName: medicine.genericName ?? ""
                ) else {
                    return
                }
                
                navigationController?.pushViewController(
                    MedicineDetailsViewController(
                        medicine: medicine,
                        generic: generic
                    ),
                    animated: true
                )
            }
            
        case .select:
            let medicineSummary = MedicineSummary(from: medicine)
            let controller = FinalizeSchedulingViewController(medicineInfo: medicineSummary)
            controller.onReminderSaved = { [weak self] reminderItem in
                self?.onReminderItemSaved?(reminderItem)
                self?.navigationController?.dismiss(animated: true)
            }
            navigationController?.pushViewController(
                controller,
                animated: true
            )
        }
    }
}

extension MedicinesViewController: UITableViewDataSource {
    
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        medicinesViewModel.medicines.count
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        
        guard indexPath.row < medicinesViewModel.medicines.count,
              let cell = tableView.dequeueReusableCell(withIdentifier: MedicineTableViewCell.identifier, for: indexPath) as? MedicineTableViewCell else {
            return UITableViewCell()
        }
        
        let medicine = medicinesViewModel.medicines[indexPath.row]
        let imageText = IconsProvider.getMedicineIconImageText(dosageType: medicine.dosageForm)
        let compressedGeneric = medicinesViewModel.compressGenericName(medicine.genericName, maxLength: 20)
        
        cell.configure(
            contentType: .medicineItem,
            reminderItem: nil,
            brandName: medicine.brandName,
            genericName: compressedGeneric,
            strength: medicine.strength,
            scheduleInfo: nil,
            imageText: imageText
        )
        return cell
    }
}

extension MedicinesViewController: UITableViewDelegate {
    
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        guard indexPath.row < medicinesViewModel.medicines.count else {
            return
        }
        
        let medicine = medicinesViewModel.medicines[indexPath.row]
        didSelectMedicine(medicine)
        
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
    
    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        
        guard editingMode == .select else {
            return nil
        }
        
        let detailsAction = UIContextualAction(style: .normal, title: String(localized: "Details")) { [weak self] _, _, completionHandler in
            guard let self, indexPath.row < self.medicinesViewModel.medicines.count else {
                completionHandler(false)
                return
            }
        
            let medicine = self.medicinesViewModel.medicines[indexPath.row]
            Task {
                guard let generic = await self.medicinesViewModel.fetchGenericByName(genericName: medicine.genericName ?? "") else {
                    return
                }
                self.navigationController?.present(MedicineDetailsViewController(medicine: medicine, generic: generic), animated: true)
            }
            completionHandler(true)
        }
        detailsAction.image = UIImage(systemName: "info.circle")
        
        let configuration = UISwipeActionsConfiguration(actions: [detailsAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}

extension MedicinesViewController: UISearchBarDelegate {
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
