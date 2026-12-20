import UIKit

class NewPlanViewController: UIViewController {
    private let medicationPlanNameField = TextFieldView()
    private let medicationPlanMedicinesSection = ScheduledMedicinesListView()
    private let saveMedicationPlanButton = FilledButton()
    private var addPrescriptionToPlanButton = DashedButton()
    private let medicationPlanPrescriptionSection = PrescriptionView()
    private let newMedicationPlanscreenScrollView = UIScrollView()
    private let newPlanScreenContentsWrapper = UIView()
    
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
        view.addSubview(newMedicationPlanscreenScrollView)
        view.addSubview(saveMedicationPlanButton)
        newPlanScreenContentsWrapper.addSubview(medicationPlanNameField)
        newPlanScreenContentsWrapper.addSubview(medicationPlanMedicinesSection)
        newPlanScreenContentsWrapper.addSubview(medicationPlanPrescriptionSection)
    }
    
    private func setupScrollView() {
        newMedicationPlanscreenScrollView.translatesAutoresizingMaskIntoConstraints = false
        newMedicationPlanscreenScrollView.addSubview(newPlanScreenContentsWrapper)
        newPlanScreenContentsWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            newMedicationPlanscreenScrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            newMedicationPlanscreenScrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            newMedicationPlanscreenScrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            newMedicationPlanscreenScrollView.bottomAnchor.constraint(equalTo: saveMedicationPlanButton.topAnchor),
            newPlanScreenContentsWrapper.topAnchor.constraint(equalTo: newMedicationPlanscreenScrollView.contentLayoutGuide.topAnchor),
            newPlanScreenContentsWrapper.leadingAnchor.constraint(equalTo: newMedicationPlanscreenScrollView.contentLayoutGuide.leadingAnchor),
            newPlanScreenContentsWrapper.trailingAnchor.constraint(equalTo: newMedicationPlanscreenScrollView.contentLayoutGuide.trailingAnchor),
            newPlanScreenContentsWrapper.bottomAnchor.constraint(equalTo: newMedicationPlanscreenScrollView.contentLayoutGuide.bottomAnchor),
            newPlanScreenContentsWrapper.widthAnchor.constraint(equalTo: newMedicationPlanscreenScrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func setupNameField() {
        medicationPlanNameField.translatesAutoresizingMaskIntoConstraints = false
        medicationPlanNameField.configure(label: "Plan name", placeholder: "Diabetes Medicines")
        NSLayoutConstraint.activate([
            medicationPlanNameField.topAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.topAnchor,
                constant: Constants.Padding.pd6
            ),
            medicationPlanNameField.leadingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicationPlanNameField.trailingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            medicationPlanNameField.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht64
            )
        ])
    }
    
    private func setupMedicinesSection() {
        medicationPlanMedicinesSection.layer.cornerRadius = Constants.Radius.rd12
        medicationPlanMedicinesSection.layer.borderWidth = Constants.StrokeWidth.st1
        medicationPlanMedicinesSection.layer.borderColor = UIColor.systemGray4.cgColor
        NSLayoutConstraint.activate([
            medicationPlanMedicinesSection.topAnchor.constraint(
                equalTo: medicationPlanNameField.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            medicationPlanMedicinesSection.leadingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicationPlanMedicinesSection.trailingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
        medicationPlanMedicinesSection.onTapAddMedicine = {
            let addMedicineViewController = AddMedicineViewController()
            addMedicineViewController.onSelectMedicine = { [weak self] medicine in
                self?.medicationPlanMedicinesSection.medicines.append(medicine)
                self?.medicationPlanMedicinesSection.reloadMedicines(nil)
            }
            self.present(UINavigationController(rootViewController: addMedicineViewController), animated: true)
        }
        medicationPlanMedicinesSection.reloadMedicines(nil)
    }

    private func setupAddPrescriptionButton() {
        medicationPlanPrescriptionSection.translatesAutoresizingMaskIntoConstraints = false
        medicationPlanPrescriptionSection.layer.cornerRadius = Constants.Radius.rd12
        medicationPlanPrescriptionSection.layer.borderWidth = Constants.StrokeWidth.st1
        medicationPlanPrescriptionSection.layer.borderColor = UIColor.systemGray4.cgColor
        NSLayoutConstraint.activate([
            medicationPlanPrescriptionSection.topAnchor.constraint(
                equalTo: medicationPlanMedicinesSection.bottomAnchor,
                constant: Constants.Padding.pd16
            ),
            medicationPlanPrescriptionSection.leadingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicationPlanPrescriptionSection.trailingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            medicationPlanPrescriptionSection.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht230
            ),
            medicationPlanPrescriptionSection.bottomAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.bottomAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
        
        medicationPlanPrescriptionSection.onTapAddPrescription = { picker in
            self.present(picker, animated: true)
        }
    }
    
    private func setupSaveButton() {
        saveMedicationPlanButton.translatesAutoresizingMaskIntoConstraints = false
        saveMedicationPlanButton.configure(title: "Save Plan", systemImageName: "checkmark")
        NSLayoutConstraint.activate([
            saveMedicationPlanButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.Padding.pd12),
            saveMedicationPlanButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.Padding.pd12),
            saveMedicationPlanButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Constants.Padding.pd6)
        ])
    }
}
