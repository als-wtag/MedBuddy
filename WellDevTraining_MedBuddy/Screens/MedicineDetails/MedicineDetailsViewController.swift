import UIKit

class MedicineDetailsViewController: UIViewController {
    private let medicineSummaryWrapper = UIView()
    private let medicineIconWrapper = UIView()
    private let medicineIcon = UIImageView()
    private let medicineBrandName = UILabel()
    private let medicineGenericName = UILabel()
    private let medicineStrength = UILabel()
    private let medicineManufacturerName = UILabel()
    private let medicineDetailsTabBar = PillTabBarView(titles: ["Overview", "Dosage", "Side Effects", "More"])
    private let medicinesDetailsWrapper = UIScrollView()
    private let medicineDetailView = MedicineDetailView()
    private let medicineActionButtonsStack = UIStackView()
    
    private let medicineInfo: Medicine?
    private let genericInfo: Generic?
    
    init(medicine: Medicine, generic: Generic) {
        self.medicineInfo = medicine
        self.genericInfo = generic
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addSubviews()
        setupMedicineSummaryWrapper()
        setupMedicineIconWrapper()
        setupMedicineIcon()
        setupMedicineBrandName()
        setupMedicineGenericName()
        setupMedicineStrength()
        setupMedicineManufacturerName()
        setupMedicineDetailsTabBar()
        setupMedicineActionButtonsStack()
        setupMedicineDetailsWrapper()
        setupMedicineDetailView()
    }
    
    private func setupView() {
        view.backgroundColor = .secondarySystemBackground
    }
    
    private func addSubviews() {
        view.addSubview(medicineSummaryWrapper)
        view.addSubview(medicineDetailsTabBar)
        view.addSubview(medicineActionButtonsStack)
        view.addSubview(medicinesDetailsWrapper)
    }
    
    private func setupMedicineIconWrapper() {
        medicineIconWrapper.translatesAutoresizingMaskIntoConstraints = false
        medicineIconWrapper.backgroundColor = UIColor.primary.withAlphaComponent(Constants.Opacity.op20)
        medicineIconWrapper.layer.cornerRadius = Constants.Radius.rd20
        NSLayoutConstraint.activate([
            medicineIconWrapper.leadingAnchor.constraint(equalTo: medicineSummaryWrapper.leadingAnchor),
            medicineIconWrapper.topAnchor.constraint(equalTo: medicineSummaryWrapper.topAnchor),
            medicineIconWrapper.heightAnchor.constraint(equalToConstant: Constants.Height.ht100),
            medicineIconWrapper.widthAnchor.constraint(equalToConstant: Constants.Height.ht100)
        ])
        medicineIconWrapper.addSubview(medicineIcon)
    }
    
    private func setupMedicineIcon() {
        medicineIcon.translatesAutoresizingMaskIntoConstraints = false
        let iconImage = IconsProvider.getMedicineIconImageText(dosageType: medicineInfo?.dosageForm ?? "tablet")
        medicineIcon.image = UIImage(named: iconImage)
        NSLayoutConstraint.activate([
            medicineIcon.centerXAnchor.constraint(equalTo: medicineIconWrapper.centerXAnchor),
            medicineIcon.centerYAnchor.constraint(equalTo: medicineIconWrapper.centerYAnchor),
            medicineIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht70),
            medicineIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht70)
        ])
    }
    
    private func setupMedicineBrandName() {
        medicineBrandName.translatesAutoresizingMaskIntoConstraints = false
        medicineBrandName.text = medicineInfo?.brandName ?? "Sergel"
        medicineBrandName.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft24)
        NSLayoutConstraint.activate([
            medicineBrandName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: Constants.Padding.pd20),
            medicineBrandName.topAnchor.constraint(equalTo: medicineSummaryWrapper.topAnchor, constant: Constants.Padding.pd12),
        ])
    }
    
    private func setupMedicineGenericName() {
        medicineGenericName.translatesAutoresizingMaskIntoConstraints = false
        medicineGenericName.text = medicineInfo?.genericName ?? "Esomeprazole"
        medicineGenericName.font = UIFont.PlusJakartaSansMedium(size: Constants.Padding.pd16)
        NSLayoutConstraint.activate([
            medicineGenericName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: Constants.Padding.pd20),
            medicineGenericName.topAnchor.constraint(equalTo: medicineBrandName.bottomAnchor),
        ])
    }
    
    private func setupMedicineStrength() {
        medicineStrength.translatesAutoresizingMaskIntoConstraints = false
        medicineStrength.text = medicineInfo?.strength ?? "20 mg"
        medicineStrength.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft14)
        NSLayoutConstraint.activate([
            medicineStrength.leadingAnchor.constraint(equalTo: medicineBrandName.trailingAnchor, constant: Constants.Padding.pd10),
            medicineStrength.firstBaselineAnchor.constraint(equalTo: medicineBrandName.firstBaselineAnchor),
        ])
    }
    
    private func setupMedicineManufacturerName() {
        medicineManufacturerName.translatesAutoresizingMaskIntoConstraints = false
        medicineManufacturerName.text = medicineInfo?.manufacturer ?? "Healthcare Pharmaceuticals Ltd."
        medicineManufacturerName.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft14)
        NSLayoutConstraint.activate([
            medicineManufacturerName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: Constants.Padding.pd20),
            medicineManufacturerName.topAnchor.constraint(equalTo: medicineGenericName.bottomAnchor, constant: Constants.Padding.pd6)
        ])
    }
    
    private func setupMedicineSummaryWrapper() {
        medicineSummaryWrapper.addSubview(medicineIconWrapper)
        medicineSummaryWrapper.addSubview(medicineBrandName)
        medicineSummaryWrapper.addSubview(medicineGenericName)
        medicineSummaryWrapper.addSubview(medicineStrength)
        medicineSummaryWrapper.addSubview(medicineManufacturerName)
        medicineSummaryWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineSummaryWrapper.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: Constants.Padding.pd16),
            medicineSummaryWrapper.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -Constants.Padding.pd16),
            medicineSummaryWrapper.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -Constants.Padding.pd40),
            medicineSummaryWrapper.heightAnchor.constraint(equalToConstant: Constants.Height.ht100)
        ])
    }
    
    private func setupMedicineDetailsTabBar() {
        medicineDetailsTabBar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineDetailsTabBar.topAnchor.constraint(equalTo: medicineSummaryWrapper.bottomAnchor, constant: Constants.Padding.pd24),
            medicineDetailsTabBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.Padding.pd16),
            medicineDetailsTabBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.Padding.pd16),
            medicineDetailsTabBar.heightAnchor.constraint(equalToConstant: Constants.Height.ht40)
        ])
        medicineDetailsTabBar.onTabSelected = { [weak self] index in
            self?.switchContent(to: index)
        }
    }
    
    private func setupMedicineActionButtonsStack() {
        medicineActionButtonsStack.axis = .horizontal
        medicineActionButtonsStack.backgroundColor = .clear
        medicineActionButtonsStack.translatesAutoresizingMaskIntoConstraints = false
        let addToPlanButton = FilledButton()
        let findAlternativesButton = FilledButton(style: .secondary)
        addToPlanButton.configure(title: String(localized: "Add to Plan"), systemImageName: "plus")
        findAlternativesButton.configure(title: String(localized: "Alternatives"), systemImageName: "arrow.down.left.arrow.up.right")
        medicineActionButtonsStack.addArrangedSubview(addToPlanButton)
        medicineActionButtonsStack.addArrangedSubview(findAlternativesButton)
        medicineActionButtonsStack.spacing = Constants.Padding.pd12
        NSLayoutConstraint.activate([
            medicineActionButtonsStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Constants.Padding.pd10),
            medicineActionButtonsStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: Constants.Padding.pd20),
            medicineActionButtonsStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -Constants.Padding.pd20),
        ])
    }
    
    private func setupMedicineDetailsWrapper() {
        medicinesDetailsWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicinesDetailsWrapper.topAnchor.constraint(equalTo: medicineDetailsTabBar.bottomAnchor, constant: Constants.Padding.pd10),
            medicinesDetailsWrapper.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            medicinesDetailsWrapper.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            medicinesDetailsWrapper.bottomAnchor.constraint(equalTo: medicineActionButtonsStack.topAnchor, constant: -Constants.Padding.pd10),
        ])
        medicinesDetailsWrapper.addSubview(medicineDetailView)
    }
    
    private func setupMedicineDetailView() {
        medicineDetailView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineDetailView.topAnchor.constraint(equalTo: medicinesDetailsWrapper.contentLayoutGuide.topAnchor, constant: Constants.Padding.pd8),
            medicineDetailView.leadingAnchor.constraint(equalTo: medicinesDetailsWrapper.contentLayoutGuide.leadingAnchor, constant: Constants.Padding.pd20),
            medicineDetailView.trailingAnchor.constraint(equalTo: medicinesDetailsWrapper.contentLayoutGuide.trailingAnchor, constant: -Constants.Padding.pd20),
            medicineDetailView.bottomAnchor.constraint(equalTo: medicinesDetailsWrapper.contentLayoutGuide.bottomAnchor),
            medicineDetailView.widthAnchor.constraint(equalTo: medicinesDetailsWrapper.frameLayoutGuide.widthAnchor, constant: -Constants.Padding.pd40)
        ])
        switchContent(to: 0)
    }
    
    private func switchContent(to index: Int) {
        switch index {
        case 0:
            medicineDetailView.configure(headingText: String(localized: "About this medicine"), descriptionText: genericInfo?.description.indication ?? "")
        case 1:
            medicineDetailView.configure(headingText: String(localized: "Dosage information"), descriptionText: genericInfo?.description.dosage ?? "")
        case 2:
            medicineDetailView.configure(headingText: String(localized: "Side effect information"), descriptionText: genericInfo?.description.sideEffects ?? "")
        default:
            medicineDetailView.configure(headingText: String(localized: "Additional information"), descriptionText: genericInfo?.combinedDescription() ?? "")
        }
    }
}
