import Foundation
import UIKit

class AddMedicineViewController: UIViewController {
    private let viewModel = MedicinesViewModel()
    private let searchBar = UISearchBar()
    private let medicineTable = UITableView()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)
    private let separatorLine = UIStackView()
    private let manualEntryButton = FilledButton(
        style: .primary,
        title: "Enter Manually",
        systemImageName: "long.text.page.and.pencil"
    )
    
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
        view.addSubview(searchBar)
        view.addSubview(medicineTable)
        view.addSubview(separatorLine)
        view.addSubview(manualEntryButton)
    }

    private func setupSearchBar() {
        searchBar.delegate = self
        searchBar.placeholder = "Search medicines..."
        searchBar.searchBarStyle = .prominent
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            searchBar.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            searchBar.trailingAnchor.constraint(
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
                equalTo: searchBar.bottomAnchor,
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
                equalTo: separatorLine.topAnchor,
                constant: -Constants.Padding.pd12
            ),
        ])
        viewModel.onResultsReset = { @MainActor [weak self] in
            self?.medicineTable.reloadData()
        }
    }
    
    func getDividerLine() -> UIView {
        let divider = UIView()
        divider.translatesAutoresizingMaskIntoConstraints = false
        divider.backgroundColor = .separator
        NSLayoutConstraint.activate([
            divider.heightAnchor.constraint(equalToConstant: Constants.Height.ht2),
        ])
        return divider
    }

    private func setupManualEntryButton() {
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
            separatorLine.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.Padding.pd20),
            separatorLine.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.Padding.pd20),
            separatorLine.bottomAnchor.constraint(equalTo: manualEntryButton.topAnchor, constant: -Constants.Padding.pd12),
            leftLine.widthAnchor.constraint(equalTo: rightLine.widthAnchor),
        ])
        
        manualEntryButton.translatesAutoresizingMaskIntoConstraints = false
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
        viewModel.fetchCompletion = {
            Task { @MainActor in
                self.medicineTable.reloadData()
                self.loadingIndicator.stopAnimating()
            }
        }
        viewModel.fetchMedicines()
    }
}

extension AddMedicineViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return viewModel.medicines.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        guard indexPath.row < viewModel.medicines.count else {
            return UITableViewCell()
        }

        let cell = UITableViewCell()
        let contents = MedicineRowView()
        let brandName = viewModel.medicines[indexPath.row].brandName
        let genericName = viewModel.medicines[indexPath.row].genericName
        let strength = viewModel.medicines[indexPath.row].strength
        let dosageType = viewModel.medicines[indexPath.row].dosageForm
        let imageText: String = IconsProvider.getMedicineIconImageText(
            dosageType: dosageType
        )
        let compressedGeneric = viewModel.compressGenericName(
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
        let medicine = viewModel.medicines[indexPath.row]
        onSelectMedicine?(medicine)
        tableView.deselectRow(at: indexPath, animated: true)
        dismiss(animated: true)
    }

    func tableView(
        _ tableView: UITableView,
        willDisplay cell: UITableViewCell,
        forRowAt indexPath: IndexPath
    ) {
        guard indexPath.row < viewModel.medicines.count else {
            return
        }

        let threshold = 5
        if indexPath.row >= viewModel.medicines.count - threshold {
            viewModel.fetchNextPage()
        }
    }
}

extension AddMedicineViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.searchMedicines(brandName: searchText)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBar.resignFirstResponder()
        searchBar.setShowsCancelButton(false, animated: true)
        viewModel.fetchMedicines()
    }

    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.setShowsCancelButton(true, animated: true)
    }
}
