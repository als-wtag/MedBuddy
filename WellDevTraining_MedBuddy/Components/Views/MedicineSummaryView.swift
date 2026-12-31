import UIKit

class MedicineSummaryView: UIView {
    private let medicineIconWrapper = UIView()
    private let medicineIcon = UIImageView()
    private let medicineBrandName = UILabel()
    private let medicineGenericName = UILabel()
    private let medicineStrength = UILabel()
    private let manufacturerName = UILabel()
    
    private var medicineInfo: MedicineSummary? = nil
    
    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        addSubviews()
        setupMedicineIconWrapper()
        setupMedicineBrandName()
        setupMedicineGenericName()
        setupMedicineStrength()
        setupManufacturerName()
    }
    
    private func addSubviews() {
        addSubview(medicineIconWrapper)
        addSubview(medicineBrandName)
        addSubview(medicineGenericName)
        addSubview(medicineStrength)
        addSubview(manufacturerName)
    }
    
    private func setupMedicineIconWrapper() {
        medicineIconWrapper.translatesAutoresizingMaskIntoConstraints = false
        medicineIconWrapper.backgroundColor = UIColor.primary.withAlphaComponent(Constants.Opacity.op20)
        medicineIconWrapper.layer.cornerRadius = Constants.Radius.rd20
        NSLayoutConstraint.activate([
            medicineIconWrapper.leadingAnchor.constraint(equalTo: leadingAnchor),
            medicineIconWrapper.topAnchor.constraint(equalTo: topAnchor),
            medicineIconWrapper.heightAnchor.constraint(equalToConstant: Constants.Height.ht100),
            medicineIconWrapper.widthAnchor.constraint(equalToConstant: Constants.Height.ht100)
        ])
        medicineIconWrapper.addSubview(medicineIcon)
        setupMedicineIcon()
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
            medicineBrandName.topAnchor.constraint(equalTo: topAnchor, constant: Constants.Padding.pd12),
        ])
    }
    
    private func setupMedicineGenericName() {
        medicineGenericName.translatesAutoresizingMaskIntoConstraints = false
        medicineGenericName.text = medicineInfo?.genericName ?? "Esomeprazole"
        medicineGenericName.font = UIFont.PlusJakartaSansLight(size: Constants.Padding.pd16)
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
    
    private func setupManufacturerName() {
        manufacturerName.translatesAutoresizingMaskIntoConstraints = false
        manufacturerName.text = medicineInfo?.manufacturer ?? "Healthcare Pharmaceuticals Ltd."
        manufacturerName.font = UIFont.PlusJakartaSansExtraLight(size: Constants.FontSize.ft14)
        NSLayoutConstraint.activate([
            manufacturerName.leadingAnchor.constraint(equalTo: medicineIconWrapper.trailingAnchor, constant: Constants.Padding.pd20),
            manufacturerName.topAnchor.constraint(equalTo: medicineGenericName.bottomAnchor, constant: Constants.Padding.pd6)
        ])
    }
    
    func configure(medicine: MedicineSummary? = nil) {
        self.medicineInfo = medicine
        setupView()
    }
}
