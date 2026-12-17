import UIKit

class NewPlanViewController: UIViewController {
    private let nameField = TextFieldView()
    private let medicinesSection = ScheduledMedicinesListView()
    private let saveButton = FilledButton(style: .primary, title: "Save Plan", systemImageName: "checkmark")
    private var addPrescriptioButton = DashedButton()
    private let prescriptionSection = PrescriptionView()
    private let scrollView = UIScrollView()
    private let contentsWrapper = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupScrollView()
        setupNameField()
        setupMedicinesSection()
        setupSaveButton()
        setupAddPrescriptionButton()
    }

    private func setupView() {
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.title = "New Plan"
    }

    private func addSubviews() {
        view.addSubview(scrollView)
        view.addSubview(saveButton)
        contentsWrapper.addSubview(nameField)
        contentsWrapper.addSubview(medicinesSection)
        contentsWrapper.addSubview(prescriptionSection)
    }
    
    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentsWrapper)
        contentsWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: saveButton.topAnchor),
            contentsWrapper.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentsWrapper.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentsWrapper.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentsWrapper.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentsWrapper.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func setupNameField() {
        nameField.translatesAutoresizingMaskIntoConstraints = false
        nameField.configure(label: "Plan name", placeholder: "Diabetes Medicines")
        NSLayoutConstraint.activate([
            nameField.topAnchor.constraint(
                equalTo: contentsWrapper.topAnchor,
                constant: Constants.Padding.pd6
            ),
            nameField.leadingAnchor.constraint(
                equalTo: contentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            nameField.trailingAnchor.constraint(
                equalTo: contentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            nameField.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht64
            )
        ])
    }
    
    private func setupMedicinesSection() {
        medicinesSection.layer.cornerRadius = Constants.Radius.rd12
        medicinesSection.layer.borderWidth = Constants.StrokeWidth.st1
        medicinesSection.layer.borderColor = UIColor.systemGray4.cgColor
        NSLayoutConstraint.activate([
            medicinesSection.topAnchor.constraint(
                equalTo: nameField.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            medicinesSection.leadingAnchor.constraint(
                equalTo: contentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicinesSection.trailingAnchor.constraint(
                equalTo: contentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
        medicinesSection.onTapAddMedicine = {
            let addMedicineViewController = AddMedicineViewController()
            addMedicineViewController.onSelectMedicine = { [weak self] medicine in
                self?.medicinesSection.medicines.append(medicine)
                self?.medicinesSection.reloadMedicines(nil)
            }
            self.present(UINavigationController(rootViewController: addMedicineViewController), animated: true)
        }
        medicinesSection.reloadMedicines(nil)
    }

    private func setupAddPrescriptionButton() {
        prescriptionSection.translatesAutoresizingMaskIntoConstraints = false
        prescriptionSection.layer.cornerRadius = Constants.Radius.rd12
        prescriptionSection.layer.borderWidth = Constants.StrokeWidth.st1
        prescriptionSection.layer.borderColor = UIColor.systemGray4.cgColor
        NSLayoutConstraint.activate([
            prescriptionSection.topAnchor.constraint(
                equalTo: medicinesSection.bottomAnchor,
                constant: Constants.Padding.pd16
            ),
            prescriptionSection.leadingAnchor.constraint(
                equalTo: contentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            prescriptionSection.trailingAnchor.constraint(
                equalTo: contentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            prescriptionSection.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht230
            ),
            prescriptionSection.bottomAnchor.constraint(
                equalTo: contentsWrapper.bottomAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
        
        prescriptionSection.onTapAddPrescription = { picker in
            self.present(picker, animated: true)
        }
    }
    
    private func setupSaveButton() {
        saveButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            saveButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.Padding.pd12),
            saveButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.Padding.pd12),
            saveButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Constants.Padding.pd6)
        ])
    }
}
