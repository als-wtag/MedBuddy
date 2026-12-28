import Foundation
import UIKit

class MedicinesViewController: UIViewController {
    private let medicinesViewModel = MedicinesViewModel()
    private let medicinesSearchBar = UISearchBar()
    private let medicineTable = UITableView()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupLoadingIndicator()
        setupMedicinesSearchBar()
        setupMedicineTable()
        fetchMedicines()
    }

    private func setupView() {
        AppBackgroundView.setupBackground(for: self.view)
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
        view.addSubview(medicinesSearchBar)
        view.addSubview(medicineTable)
    }

    private func setupMedicinesSearchBar() {
        medicinesSearchBar.backgroundColor = .clear
        medicinesSearchBar.delegate = self
        medicinesSearchBar.placeholder = "Search medicines..."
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
        medicineTable.backgroundColor = .clear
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
            ),
            medicineTable.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd10
            ),
        ])
        medicineTable.register(MedicineTableViewCell.self,forCellReuseIdentifier: MedicineTableViewCell.identifier)
        medicinesViewModel.onResultsReset = { @MainActor [weak self] in
            self?.medicineTable.reloadData()
        }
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

extension MedicinesViewController: UITableViewDataSource {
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
        let brandName = medicinesViewModel.medicines[indexPath.row].brandName
        let genericName = medicinesViewModel.medicines[indexPath.row].genericName
        let strength = medicinesViewModel.medicines[indexPath.row].strength
        let dosageType = medicinesViewModel.medicines[indexPath.row].dosageForm
        let imageText: String = IconsProvider.getMedicineIconImageText(
            dosageType: dosageType
        )
        let compressedGeneric = medicinesViewModel.compressGenericName(genericName, maxLength: 20)
        cell.configure(
            contentType: .medicineItem,
            reminderItem: nil,
            brandName: brandName,
            genericName: compressedGeneric,
            strength: strength,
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
        let medicine = medicinesViewModel.medicines[indexPath.row]
        Task {
            guard let generic = await medicinesViewModel.fetchGenericByName(genericName: medicine.genericName ?? "") else { return }
            navigationController?.pushViewController(
                MedicineDetailsViewController(medicine: medicine, generic: generic),
                animated: true
            )
        }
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
