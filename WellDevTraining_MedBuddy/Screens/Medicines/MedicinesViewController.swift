import Foundation
import UIKit

class MedicinesViewController: UIViewController {
    private let viewModel = MedicinesViewModel()
    private let searchBar = UISearchBar()
    private let medicineTable = UITableView()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupLoadingIndicator()
        setupSearchBar()
        setupMedicineTable()
        fetchMedicines()
    }

    private func setupView() {
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        title = "Medicines"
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
        view.addSubview(searchBar)
        view.addSubview(medicineTable)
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
        navigationItem.rightBarButtonItem = loadingItem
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
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd10
            ),
        ])
        viewModel.onResultsReset = { @MainActor [weak self] in
            self?.medicineTable.reloadData()
        }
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

extension MedicinesViewController: UITableViewDataSource {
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
        let compressedGeneric = viewModel.compressGenericName(genericName, maxLength: 20)
        contents.configure(
            title: brandName,
            subTitle: compressedGeneric,
            strength: strength,
            imageText: imageText
        )
        cell.contentView.addSubview(contents)
        cell.accessoryType = .disclosureIndicator
        return cell
    }
}

extension MedicinesViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let medicine = viewModel.medicines[indexPath.row]
        Task {
            if let medicine = await viewModel.fetchMedicineById(
                id: "\(medicine.id)"
            ) {
                print(medicine)
                navigationController?.pushViewController(
                    MedicineDetailsViewController(),
                    animated: true
                )
            }
        }
        tableView.deselectRow(at: indexPath, animated: true)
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

extension MedicinesViewController: UISearchBarDelegate {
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
