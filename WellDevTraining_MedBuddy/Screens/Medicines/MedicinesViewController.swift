import Foundation
import UIKit

class MedicinesViewController: UIViewController {
    private let viewModel = MedicinesViewModel()
    private let searchBar = UISearchBar()
    private let medicineTable = UITableView()
    private lazy var spinner = LoadingSpinnerAlert.loadingAlert(view: self.view)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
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
                constant: 12
            ),
            searchBar.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -12
            ),
        ])
    }

    private func setupMedicineTable() {
        medicineTable.dataSource = self
        medicineTable.delegate = self
        medicineTable.rowHeight = 80
        medicineTable.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineTable.topAnchor.constraint(
                equalTo: searchBar.bottomAnchor,
                constant: 12
            ),
            medicineTable.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 12
            ),
            medicineTable.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -12
            ),
            medicineTable.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -10
            ),
        ])
    }
    
    private func fetchMedicines() {
        self.spinner.isHidden = false
        viewModel.fetchCompletion = {
            [weak self] medicines in
            guard let self else { return }
            self.viewModel.medicines = medicines
            Task { @MainActor in
                self.medicineTable.reloadData()
                self.spinner.isHidden = true
            }
        }
        viewModel.fetchMedicines(page: viewModel.currentPage)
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
        let cell = UITableViewCell()
        let contents = MedicineRowView()
        let brandName = viewModel.medicines[indexPath.row].brandName
        let genericName = viewModel.medicines[indexPath.row].genericName
        let strength = viewModel.medicines[indexPath.row].strength
        let dosageType = viewModel.medicines[indexPath.row].dosageForm
        let imageText: String = viewModel.getMedicineIconImageText(
            dosageType: dosageType
        )
        contents.configure(
            title: brandName,
            subTitle: "\(genericName) - \(strength)",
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
            if let medicine = await viewModel.fetchMedicineById(id: "\(medicine.id)") {
                navigationController?.pushViewController(
                    MedicineDetailsViewController(),
                    animated: true
                )
            }
        }
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

extension MedicinesViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.searchMedicines(brandName: searchText, page: 1, limit: 20)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBar.resignFirstResponder()
        searchBar.setShowsCancelButton(false, animated: true)
    }

    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.setShowsCancelButton(true, animated: true)
    }
}
