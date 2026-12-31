import UIKit

enum EditingMode {
    case new
    case update
}

class NewPlanViewController: UIViewController {
    let editingMode: EditingMode
    let plan: MedicationPlan?
    
    private let medicationPlanNameField = TextFieldView()
    private let planStatusWrapper = UIStackView()
    private let planStatusLabel = UILabel()
    private let planStatusSwitch = UISwitch()
    private let medicationPlanMedicinesSection: ScheduledMedicinesListView
    private let saveMedicationPlanButton = FilledButton()
    private var addPrescriptionToPlanButton = DashedButton()
    private let medicationPlanPrescriptionSection = PrescriptionView()
    private let newMedicationPlanScreenScrollView = UIScrollView()
    private let newPlanScreenContentsWrapper = UIView()
    
    var onPlanSave: ((MedicationPlan) -> ())?

    
    init(editingMode: EditingMode = .new, plan: MedicationPlan? = nil) {
        self.editingMode = editingMode
        self.plan = plan
        if editingMode == .update, let plan {
            medicationPlanMedicinesSection = ScheduledMedicinesListView(planCreationMode: .update(plan))
        } else {
            medicationPlanMedicinesSection = ScheduledMedicinesListView()
        }

        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupNewMedicationPlanScreenScrollView()
        setupMedicationPlanNameField()
        setupPlanStatusControl()
        setupMedicationPlanMedicinesSection()
        setupSaveMedicationPlanButton()
        setupAddPrescriptionToPlanButton()
        populateFields()
    }

    private func setupView() {
        view.backgroundColor = .secondarySystemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.title = editingMode == .new ? String(localized: "New Plan") : String(localized: "Modify Plan")
    }

    private func addSubviews() {
        view.addSubview(newMedicationPlanScreenScrollView)
        view.addSubview(saveMedicationPlanButton)
        newPlanScreenContentsWrapper.addSubview(medicationPlanNameField)
        planStatusWrapper.addArrangedSubview(planStatusLabel)
        planStatusWrapper.addArrangedSubview(planStatusSwitch)
        newPlanScreenContentsWrapper.addSubview(planStatusWrapper)
        newPlanScreenContentsWrapper.addSubview(medicationPlanMedicinesSection)
        newPlanScreenContentsWrapper.addSubview(medicationPlanPrescriptionSection)
    }
    
    private func setupPlanStatusControl() {
        planStatusWrapper.translatesAutoresizingMaskIntoConstraints = false
        planStatusWrapper.axis = .horizontal
        planStatusWrapper.alignment = .center
        planStatusWrapper.distribution = .equalSpacing
        planStatusLabel.text = String(localized: "Active Plan")
        planStatusLabel.font = .PlusJakartaSansMedium(size: Constants.FontSize.ft16)
        planStatusLabel.textColor = .label
        planStatusSwitch.isOn = false
        NSLayoutConstraint.activate([
            planStatusWrapper.topAnchor.constraint(
                equalTo: medicationPlanNameField.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            planStatusWrapper.leadingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.leadingAnchor,
                constant: Constants.Padding.pd16
            ),
            planStatusWrapper.trailingAnchor.constraint(
                equalTo: newPlanScreenContentsWrapper.trailingAnchor,
                constant: -Constants.Padding.pd16
            ),
            planStatusWrapper.heightAnchor.constraint(equalToConstant: Constants.Height.ht44)
        ])
    }
    
    private func setupNewMedicationPlanScreenScrollView() {
        newMedicationPlanScreenScrollView.translatesAutoresizingMaskIntoConstraints = false
        newMedicationPlanScreenScrollView.addSubview(newPlanScreenContentsWrapper)
        newPlanScreenContentsWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            newMedicationPlanScreenScrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            newMedicationPlanScreenScrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            newMedicationPlanScreenScrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            newMedicationPlanScreenScrollView.bottomAnchor.constraint(equalTo: saveMedicationPlanButton.topAnchor),
            newPlanScreenContentsWrapper.topAnchor.constraint(equalTo: newMedicationPlanScreenScrollView.contentLayoutGuide.topAnchor),
            newPlanScreenContentsWrapper.leadingAnchor.constraint(equalTo: newMedicationPlanScreenScrollView.contentLayoutGuide.leadingAnchor),
            newPlanScreenContentsWrapper.trailingAnchor.constraint(equalTo: newMedicationPlanScreenScrollView.contentLayoutGuide.trailingAnchor),
            newPlanScreenContentsWrapper.bottomAnchor.constraint(equalTo: newMedicationPlanScreenScrollView.contentLayoutGuide.bottomAnchor),
            newPlanScreenContentsWrapper.widthAnchor.constraint(equalTo: newMedicationPlanScreenScrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func setupMedicationPlanNameField() {
        medicationPlanNameField.translatesAutoresizingMaskIntoConstraints = false
        medicationPlanNameField.configure(label: String(localized: "Plan name"), placeholder: String(localized: "Diabetes Medicines"))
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
    
    private func setupMedicationPlanMedicinesSection() {
        
        medicationPlanMedicinesSection.backgroundColor = .systemGray5
        medicationPlanMedicinesSection.layer.cornerRadius = Constants.Radius.rd12
        medicationPlanMedicinesSection.layer.borderWidth = Constants.StrokeWidth.st1
        medicationPlanMedicinesSection.layer.borderColor = UIColor.systemGray3.cgColor
        NSLayoutConstraint.activate([
            medicationPlanMedicinesSection.topAnchor.constraint(
                equalTo: planStatusWrapper.bottomAnchor,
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
            let addMedicineViewController = MedicinesViewController(editingMode: .select)
            addMedicineViewController.onReminderItemSaved = { [weak self] reminderItem in
                self?.medicationPlanMedicinesSection.newPlanViewModel.addReminderItem(reminderItem)
                self?.medicationPlanMedicinesSection.reloadMedicines(nil)
                self?.medicationPlanMedicinesSection.updateHeading()
            }
            self.present(UINavigationController(rootViewController: addMedicineViewController), animated: true)
        }
        
        medicationPlanMedicinesSection.onTapEditMedicine = { [weak self] reminderItem in
            let finalizeSchedulingViewController = FinalizeSchedulingViewController(medicineInfo: reminderItem.medicine, viewMode: .edit, reminderItem: reminderItem)
            finalizeSchedulingViewController.onReminderSaved = { [weak self] reminderItem in
                self?.medicationPlanMedicinesSection.newPlanViewModel.updateReminderItem(reminderItem)
                self?.medicationPlanMedicinesSection.reloadMedicines(nil)
                self?.dismiss(animated: true)
            }
            self?.present(UINavigationController(rootViewController: finalizeSchedulingViewController), animated: true)
        }
        
        medicationPlanMedicinesSection.reloadMedicines(nil)
    }

    private func setupAddPrescriptionToPlanButton() {
        medicationPlanPrescriptionSection.backgroundColor = .systemGray5
        medicationPlanPrescriptionSection.translatesAutoresizingMaskIntoConstraints = false
        medicationPlanPrescriptionSection.layer.cornerRadius = Constants.Radius.rd12
        medicationPlanPrescriptionSection.layer.borderWidth = Constants.StrokeWidth.st1
        medicationPlanPrescriptionSection.layer.borderColor = UIColor.systemGray3.cgColor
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
    
    private func setupSaveMedicationPlanButton() {
        saveMedicationPlanButton.translatesAutoresizingMaskIntoConstraints = false
        saveMedicationPlanButton.configure(title: String(localized: "Save Plan"), systemImageName: "checkmark")
        NSLayoutConstraint.activate([
            saveMedicationPlanButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.Padding.pd12),
            saveMedicationPlanButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.Padding.pd12),
            saveMedicationPlanButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Constants.Padding.pd6)
        ])
        saveMedicationPlanButton.addTarget(self, action: #selector(didTapSaveButton), for: .touchUpInside)
    }
    
    @objc func didTapSaveButton() {
        let plan = MedicationPlan(
            id: self.plan?.id ?? UUID(),
            title: medicationPlanNameField.textField.text ?? "",
            isActive: planStatusSwitch.isOn,
            reminders: medicationPlanMedicinesSection.newPlanViewModel.reminderItems,
            prescriptionImage: medicationPlanPrescriptionSection.selectedImage?.jpegData(compressionQuality: 0.8)
        )
        onPlanSave?(plan)
    }
    
    func populateFields() {
        guard editingMode == .update, let plan else {
            return
        }
        medicationPlanNameField.textField.text = plan.title
        planStatusSwitch.isOn = plan.isActive
        medicationPlanMedicinesSection.newPlanViewModel.reminderItems = plan.reminders
        if let data = plan.prescriptionImage {
            medicationPlanPrescriptionSection.displayImage(UIImage(data: data))
        }
        medicationPlanMedicinesSection.reloadMedicines(nil)
    }
}
