import Foundation
import UIKit

class AddMedicineViewController: UIViewController {
    private let medicinesViewModel = MedicinesViewModel()
    private let medicineSearchBar = UISearchBar()
    private let medicineTable = UITableView()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)
    private let manualEntrySeparatorLine = UIStackView()
    private let manualEntryButton = FilledButton()
    
    var onSelectMedicine: ((Medicine) -> ())?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupLoadingIndicator()
        setupSearchBar()
        setupMedicineTable()
        fetchMedicines()
        setupManualEntryButton()
    }

    private func setupView() {
        view.backgroundColor = .systemBackground
        title = "Select from database"
    }
    
    @objc private func didTapClose() {
        dismiss(animated: true)
    }

    private func addSubviews() {
        view.addSubview(medicineSearchBar)
        view.addSubview(medicineTable)
        view.addSubview(manualEntrySeparatorLine)
        view.addSubview(manualEntryButton)
    }

    private func setupSearchBar() {
        medicineSearchBar.delegate = self
        medicineSearchBar.placeholder = "Search medicines..."
        medicineSearchBar.searchBarStyle = .prominent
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
                equalTo: manualEntrySeparatorLine.topAnchor,
                constant: -Constants.Padding.pd12
            ),
        ])
        medicinesViewModel.onResultsReset = { @MainActor [weak self] in
            self?.medicineTable.reloadData()
        }
    }
    
    func getDividerLine() -> UIView {
        let dividerLine = UIView()
        dividerLine.translatesAutoresizingMaskIntoConstraints = false
        dividerLine.backgroundColor = .separator
        NSLayoutConstraint.activate([
            dividerLine.heightAnchor.constraint(equalToConstant: Constants.Height.ht2),
        ])
        return dividerLine
    }

    private func setupManualEntryButton() {
        manualEntrySeparatorLine.translatesAutoresizingMaskIntoConstraints = false
        manualEntrySeparatorLine.axis = .horizontal
        manualEntrySeparatorLine.distribution = .fill
        manualEntrySeparatorLine.alignment = .center
        manualEntrySeparatorLine.spacing = Constants.Padding.pd12
        
        let leftSeparatorLine = getDividerLine()
        let rightSeparatorLine = getDividerLine()
        
        let separatorLabel = UILabel()
        separatorLabel.text = "Can't find your medicine?"
        separatorLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft16)
        separatorLabel.textAlignment = .center
        separatorLabel.translatesAutoresizingMaskIntoConstraints = false
        
        manualEntrySeparatorLine.addArrangedSubview(leftSeparatorLine)
        manualEntrySeparatorLine.addArrangedSubview(separatorLabel)
        manualEntrySeparatorLine.addArrangedSubview(rightSeparatorLine)
        
        NSLayoutConstraint.activate([
            manualEntrySeparatorLine.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.Padding.pd20),
            manualEntrySeparatorLine.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.Padding.pd20),
            manualEntrySeparatorLine.bottomAnchor.constraint(equalTo: manualEntryButton.topAnchor, constant: -Constants.Padding.pd12),
            leftSeparatorLine.widthAnchor.constraint(equalTo: rightSeparatorLine.widthAnchor),
        ])
        
        manualEntryButton.translatesAutoresizingMaskIntoConstraints = false
        manualEntryButton.configure(title: "Enter Manually", systemImageName: "long.text.page.and.pencil")
        NSLayoutConstraint.activate([
            manualEntryButton.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            manualEntryButton.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            manualEntryButton.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            )
        ])
    }

    private func fetchMedicines() {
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

        let cell = UITableViewCell()
        let contents = MedicineRowView()
        let brandName = medicinesViewModel.medicines[indexPath.row].brandName
        let genericName = medicinesViewModel.medicines[indexPath.row].genericName
        let strength = medicinesViewModel.medicines[indexPath.row].strength
        let dosageType = medicinesViewModel.medicines[indexPath.row].dosageForm
        let imageText: String = IconsProvider.getMedicineIconImageText(
            dosageType: dosageType
        )
        let compressedGeneric = medicinesViewModel.compressGenericName(
            genericName,
            maxLength: 20
        )
        contents.configure(
            title: brandName,
            subTitle: compressedGeneric,
            strength: strength,
            imageText: imageText
        )
        cell.contentView.addSubview(contents)
        return cell
    }
}

extension AddMedicineViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let medicine = medicinesViewModel.medicines[indexPath.row]
        onSelectMedicine?(medicine)
        tableView.deselectRow(at: indexPath, animated: true)
        dismiss(animated: true)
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
