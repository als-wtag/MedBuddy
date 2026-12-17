import UIKit

class MedicineRowView: UIView {
    private let medicineIcon = UIImageView()
    private let medicineInfoWrapper = UIStackView()
    private let strengthLabel = UILabel()
    private let brandNameWrapper = UIStackView()
    private let medicineLabel = UILabel()
    private let medicineSubLabel = UILabel()

    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupMedicineIcon()
        setupMedicineTextWraper()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: Constants.Height.ht80)
        ])
    }

    private func addSubviews() {
        addSubview(medicineIcon)
        addSubview(medicineInfoWrapper)
    }

    private func setupMedicineIcon() {
        medicineIcon.translatesAutoresizingMaskIntoConstraints = false
        medicineIcon.image = UIImage.tablet
        NSLayoutConstraint.activate([
            medicineIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht60),
            medicineIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht60),
            medicineIcon.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            medicineIcon.centerYAnchor.constraint(equalTo: centerYAnchor),
        ])
    }
    
    private func setupStrengthLabel() {
        strengthLabel.text = "500 mg"
        strengthLabel.textAlignment = .left
        strengthLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft12)
        strengthLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
    }

    private func setupMedicineLabel() {
        medicineLabel.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        medicineLabel.text = "Metformin"
        medicineLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft16)
        medicineLabel.textColor = .label
        medicineLabel.translatesAutoresizingMaskIntoConstraints = false
    }

    private func setupMedicineSubLabel() {
        medicineSubLabel.text = "1 tablet - 9:00 AM"
        medicineSubLabel.numberOfLines = Constants.NumberOfLines.ln1
        medicineSubLabel.font = UIFont.InterTightRegular(size: Constants.FontSize.ft14)
        medicineSubLabel.textColor = .secondaryLabel
        medicineSubLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupBrandNameWrapper() {
        brandNameWrapper.axis = .horizontal
        brandNameWrapper.alignment = .firstBaseline
        brandNameWrapper.distribution = .fill
        brandNameWrapper.spacing = Constants.Padding.pd8
        brandNameWrapper.translatesAutoresizingMaskIntoConstraints = false
        setupMedicineLabel()
        setupStrengthLabel()
        brandNameWrapper.addArrangedSubview(medicineLabel)
        brandNameWrapper.addArrangedSubview(strengthLabel)
    }

    private func setupMedicineTextWraper() {
        setupBrandNameWrapper()
        setupMedicineSubLabel()
        medicineInfoWrapper.axis = .vertical
        medicineInfoWrapper.alignment = .fill
        medicineInfoWrapper.distribution = .fill
        medicineInfoWrapper.spacing = Constants.Padding.pd4
        medicineInfoWrapper.translatesAutoresizingMaskIntoConstraints = false
        medicineInfoWrapper.addArrangedSubview(brandNameWrapper)
        medicineInfoWrapper.addArrangedSubview(medicineSubLabel)

        NSLayoutConstraint.activate([
            medicineInfoWrapper.leadingAnchor.constraint(
                equalTo: medicineIcon.trailingAnchor,
                constant: Constants.Padding.pd24
            ),
            medicineInfoWrapper.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),
        ])
    }

    func configure(
        title: String,
        subTitle: String,
        strength: String,
        imageText: String = "tablet"
    ) {
        strengthLabel.text = strength
        medicineLabel.text = title
        medicineSubLabel.text = subTitle
        medicineIcon.image = UIImage(named: imageText)
    }
}
