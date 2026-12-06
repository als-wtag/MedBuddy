import UIKit

class MedicineDetailsViewController: UIViewController {
    private let medicineSummaryWrapper = UIView()
    private let medicineIconWrapper = UIView()
    private let medicineIcon = UIImageView()
    private let medicineBrandName = UILabel()
    private let medicineGenericName = UILabel()
    private let medicineStrength = UILabel()
    private let manufacturerName = UILabel()
    private let tabBar = PillTabBarView(titles: ["Overview", "Dosage", "Side Effects", "More"])
    private let detailsWrapper = UIScrollView()
    private let detailView = MedicineDetailView()
    private let actionButtonsStack = UIStackView()
    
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
        setupTabBar()
        setupDetailsWrapper()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
    }
    
    private func addSubviews() {
        view.addSubview(medicineSummaryWrapper)
        view.addSubview(detailsWrapper)
    }
    
    private func setupMedicineIconWrapper() {
        medicineIconWrapper.translatesAutoresizingMaskIntoConstraints = false
        medicineIconWrapper.backgroundColor = UIColor(hex: "#1c61fd33")
        medicineIconWrapper.layer.cornerRadius = 20
        NSLayoutConstraint.activate([
            medicineIconWrapper.leadingAnchor.constraint(equalTo: medicineSummaryWrapper.leadingAnchor, constant: 0),
            medicineIconWrapper.topAnchor.constraint(equalTo: medicineSummaryWrapper.topAnchor, constant: 0),
            medicineIconWrapper.heightAnchor.constraint(equalToConstant: 100),
            medicineIconWrapper.widthAnchor.constraint(equalToConstant: 100)
        ])
        medicineIconWrapper.addSubview(medicineIcon)
        setupMedicineIcon()
    }
    
    private func setupMedicineIcon() {
        medicineIcon.translatesAutoresizingMaskIntoConstraints = false
        let iconImage = getMedicineIconImageText(dosageType: medicineInfo?.dosageForm ?? "tablet")
        medicineIcon.image = UIImage(named: iconImage)
        NSLayoutConstraint.activate([
            medicineIcon.centerXAnchor.constraint(equalTo: medicineIconWrapper.centerXAnchor),
            medicineIcon.centerYAnchor.constraint(equalTo: medicineIconWrapper.centerYAnchor),
            medicineIcon.heightAnchor.constraint(equalToConstant: 70),
            medicineIcon.widthAnchor.constraint(equalToConstant: 70)
        ])
    }
    
    private func setupMedicineBrandName() {
        medicineBrandName.translatesAutoresizingMaskIntoConstraints = false
        medicineBrandName.text = medicineInfo?.brandName ?? "Sergel"
        medicineBrandName.font = UIFont.PlusJakartaSansSemiBold(size: 24)
        NSLayoutConstraint.activate([
            medicineBrandName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: 20),
            medicineBrandName.topAnchor.constraint(equalTo: medicineSummaryWrapper.topAnchor, constant: 12),
        ])
    }
    
    private func setupMedicineGenericName() {
        medicineGenericName.translatesAutoresizingMaskIntoConstraints = false
        medicineGenericName.text = medicineInfo?.genericName ?? "Esomeprazole"
        medicineGenericName.font = UIFont.PlusJakartaSansLight(size: 16)
        NSLayoutConstraint.activate([
            medicineGenericName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: 20),
            medicineGenericName.topAnchor.constraint(equalTo: medicineBrandName.bottomAnchor, constant: 0),
        ])
    }
    
    private func setupMedicineStrength() {
        medicineStrength.translatesAutoresizingMaskIntoConstraints = false
        medicineStrength.text = medicineInfo?.strength ?? "20 mg"
        medicineStrength.font = UIFont.PlusJakartaSansMedium(size: 14)
        NSLayoutConstraint.activate([
            medicineStrength.leadingAnchor.constraint(equalTo: medicineBrandName.trailingAnchor, constant: 10),
            medicineStrength.firstBaselineAnchor.constraint(equalTo: medicineBrandName.firstBaselineAnchor, constant: 0),
        ])
    }
    
    private func setupManufacturerName() {
        manufacturerName.translatesAutoresizingMaskIntoConstraints = false
        manufacturerName.text = medicineInfo?.manufacturer ?? "Healthcare Pharmaceuticals Ltd."
        manufacturerName.font = UIFont.PlusJakartaSansExtraLight(size: 14)
        NSLayoutConstraint.activate([
            manufacturerName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: 20),
            manufacturerName.topAnchor.constraint(equalTo: medicineGenericName.bottomAnchor, constant: 6)
        ])
    }
    
    private func setupMedicineSummaryWrapper() {
        medicineSummaryWrapper.addSubview(medicineIconWrapper)
        medicineSummaryWrapper.addSubview(medicineBrandName)
        medicineSummaryWrapper.addSubview(medicineGenericName)
        medicineSummaryWrapper.addSubview(medicineStrength)
        medicineSummaryWrapper.addSubview(manufacturerName)
        setupMedicineIconWrapper()
        setupMedicineBrandName()
        setupMedicineGenericName()
        setupMedicineStrength()
        setupManufacturerName()
        medicineSummaryWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineSummaryWrapper.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            medicineSummaryWrapper.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            medicineSummaryWrapper.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -40),
            medicineSummaryWrapper.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
    
    private func setupTabBar() {
        tabBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tabBar)
        NSLayoutConstraint.activate([
            tabBar.topAnchor.constraint(equalTo: medicineSummaryWrapper.bottomAnchor, constant: 24),
            tabBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            tabBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            tabBar.heightAnchor.constraint(equalToConstant: 40)
        ])
        tabBar.onTabSelected = { [weak self] index in
            self?.switchContent(to: index)
        }
    }
    
    private func setupActionButtonsStack() {
        actionButtonsStack.axis = .horizontal
        actionButtonsStack.backgroundColor = .clear
        actionButtonsStack.translatesAutoresizingMaskIntoConstraints = false
        let takeNowButton = PrimaryButton(title: "Add to Plan", systemImageName: "plus")
        let skipButton = SecondaryButton(title: "Alternatives", systemImageName: "arrow.down.left.arrow.up.right")
        actionButtonsStack.addArrangedSubview(takeNowButton)
        actionButtonsStack.addArrangedSubview(skipButton)
        actionButtonsStack.spacing = 12
        view.addSubview(actionButtonsStack)
        NSLayoutConstraint.activate([
            actionButtonsStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            actionButtonsStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            actionButtonsStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
        ])
    }
    
    private func setupDetailsWrapper() {
        setupActionButtonsStack()
        detailsWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            detailsWrapper.topAnchor.constraint(equalTo: tabBar.bottomAnchor, constant: 10),
            detailsWrapper.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            detailsWrapper.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            detailsWrapper.bottomAnchor.constraint(equalTo: actionButtonsStack.topAnchor, constant: -10),
        ])
        detailsWrapper.addSubview(detailView)
        setupDetailView()
    }
    
    private func setupDetailView() {
        detailView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            detailView.topAnchor.constraint(equalTo: detailsWrapper.contentLayoutGuide.topAnchor, constant: 8),
            detailView.leadingAnchor.constraint(equalTo: detailsWrapper.contentLayoutGuide.leadingAnchor, constant: 20),
            detailView.trailingAnchor.constraint(equalTo: detailsWrapper.contentLayoutGuide.trailingAnchor, constant: -20),
            detailView.bottomAnchor.constraint(equalTo: detailsWrapper.contentLayoutGuide.bottomAnchor),
            detailView.widthAnchor.constraint(equalTo: detailsWrapper.frameLayoutGuide.widthAnchor, constant: -40)
        ])
        switchContent(to: 0)
    }
    
    private func switchContent(to index: Int) {
        switch index {
        case 0:
            detailView.configure(headingText: "About this medicine", descriptionText: genericInfo?.description.indication ?? "")
        case 1:
            detailView.configure(headingText: "Dosage information", descriptionText: genericInfo?.description.dosage ?? "")
        case 2:
            detailView.configure(headingText: "Side effect information", descriptionText: genericInfo?.description.sideEffects ?? "")
        default:
            detailView.configure(headingText: "Additional information", descriptionText: genericInfo?.combinedDescription() ?? "")
        }
    }
}
