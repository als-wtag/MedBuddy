import UIKit

class NewPlanViewController: UIViewController {

    private let nameField = TextFieldView()
    private let wrap = ScheduledMedicinesListView()
    private let saveButton = PrimaryButton(title: "Save Plan", systemImageName: "checkmark")
    private var addPrescriptioButton = DashedButton()
    private let pres = PrescriptionView()
    private let prescriptionSection = PrescriptionView()
    override func viewDidLoad() {
        super.viewDidLoad()

        setupView()
        addSubviews()
        setupNameField()
    }

    private func setupView() {
        view.backgroundColor = .systemBackground

        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.title = "New Plan"

        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()

        appearance.largeTitleTextAttributes = [
            .font: UIFont.PlusJakartaSansSemiBold(size: 34),
            .foregroundColor: UIColor.label
        ]

        appearance.titleTextAttributes = [
            .font: UIFont.PlusJakartaSansSemiBold(size: 17),
            .foregroundColor: UIColor.label
        ]

        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
        navigationItem.compactAppearance = appearance
    }

    private func addSubviews() {
        view.addSubview(nameField)
        view.addSubview(wrap)
        view.addSubview(prescriptionSection)
    }

    private func setupNameField() {
        nameField.translatesAutoresizingMaskIntoConstraints = false

        nameField.fieldLabel.text = "Plan name"
        nameField.textField.placeholder = "Diabetes Medicines"

        NSLayoutConstraint.activate([
            nameField.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 12
            ),
            nameField.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 12
            ),
            nameField.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -12
            ),
            nameField.heightAnchor.constraint(
                equalToConstant: 64
            )
        ])

        wrap.layer.cornerRadius = 12
        wrap.layer.borderWidth = 1
        wrap.layer.borderColor = UIColor.systemGray4.cgColor

        NSLayoutConstraint.activate([
            wrap.topAnchor.constraint(
                equalTo: nameField.bottomAnchor,
                constant: 12
            ),
            wrap.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 12
            ),
            wrap.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -12
            )
        ])

        // Initial table height is zero.
        // Reloading the medicines updates the container height.
        wrap.reloadMedicines(nil)
        
        
        saveButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(saveButton)
        NSLayoutConstraint.activate([
            saveButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            saveButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            saveButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12)
        ])
        
        setupAddPrescriptionButton()
    }
    
    private func setupAddPrescriptionButton() {
        prescriptionSection.layer.cornerRadius = 12
        prescriptionSection.layer.borderWidth = 1
        prescriptionSection.layer.borderColor = UIColor.systemGray4.cgColor

        prescriptionSection.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            prescriptionSection.topAnchor.constraint(
                equalTo: wrap.bottomAnchor,
                constant: 16
            ),
            prescriptionSection.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 12
            ),
            prescriptionSection.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -12
            ),
            prescriptionSection.heightAnchor.constraint(
                equalToConstant: 108
            )
        ])
    }

}
