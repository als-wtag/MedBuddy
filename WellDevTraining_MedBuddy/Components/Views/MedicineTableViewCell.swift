import UIKit

class MedicineTableViewCell: UITableViewCell {

    static let identifier = "MedicineTableViewCell"

    private let medicineIcon = UIImageView()
    private let medicineInfoWrapper = UIStackView()
    private let medicineStrengthLabel = UILabel()
    private let medicineBrandNameWrapper = UIStackView()
    private let medicineLabel = UILabel()
    private let medicineSubLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        selectionStyle = .none

        setupView()
        addSubviews()
        setupMedicineIcon()
        setupMedicineLabel()
        setupStrengthLabel()
        setupBrandNameWrapper()
        setupMedicineSubLabel()
        setupMedicineTextWrapper()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        accessoryType = .disclosureIndicator
    }

    private func addSubviews() {
        contentView.addSubview(medicineIcon)
        contentView.addSubview(medicineInfoWrapper)
    }

    private func setupMedicineIcon() {
        medicineIcon.translatesAutoresizingMaskIntoConstraints = false
        medicineIcon.image = UIImage.tablet

        NSLayoutConstraint.activate([
            medicineIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht60),
            medicineIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht60),
            medicineIcon.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            medicineIcon.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    private func setupStrengthLabel() {
        medicineStrengthLabel.textAlignment = .left
        medicineStrengthLabel.font = UIFont.PlusJakartaSansRegular(
            size: Constants.FontSize.ft12
        )
        medicineStrengthLabel.setContentCompressionResistancePriority(
            .required,
            for: .horizontal
        )
    }

    private func setupMedicineLabel() {
        medicineLabel.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        medicineLabel.font = UIFont.PlusJakartaSansRegular(
            size: Constants.FontSize.ft16
        )
    }

    private func setupMedicineSubLabel() {
        medicineSubLabel.numberOfLines = Constants.NumberOfLines.ln1
        medicineSubLabel.font = UIFont.InterTightRegular(
            size: Constants.FontSize.ft14
        )
        medicineSubLabel.textColor = .darkGray
    }

    private func setupBrandNameWrapper() {
        medicineBrandNameWrapper.axis = .horizontal
        medicineBrandNameWrapper.alignment = .firstBaseline
        medicineBrandNameWrapper.distribution = .fill
        medicineBrandNameWrapper.spacing = Constants.Padding.pd8

        medicineBrandNameWrapper.addArrangedSubview(medicineLabel)
        medicineBrandNameWrapper.addArrangedSubview(medicineStrengthLabel)
    }

    private func setupMedicineTextWrapper() {
        medicineInfoWrapper.axis = .vertical
        medicineInfoWrapper.alignment = .fill
        medicineInfoWrapper.distribution = .fill
        medicineInfoWrapper.spacing = Constants.Padding.pd4
        medicineInfoWrapper.translatesAutoresizingMaskIntoConstraints = false

        medicineInfoWrapper.addArrangedSubview(medicineBrandNameWrapper)
        medicineInfoWrapper.addArrangedSubview(medicineSubLabel)

        NSLayoutConstraint.activate([
            medicineInfoWrapper.leadingAnchor.constraint(
                equalTo: medicineIcon.trailingAnchor,
                constant: Constants.Padding.pd24
            ),
            medicineInfoWrapper.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            medicineInfoWrapper.centerYAnchor.constraint(
                equalTo: contentView.centerYAnchor
            )
        ])
    }

    func configure(
        title: String,
        subTitle: String,
        strength: String,
        imageText: String = "tablet"
    ) {
        medicineStrengthLabel.text = strength
        medicineLabel.text = title
        medicineSubLabel.text = subTitle
        medicineIcon.image = UIImage(named: imageText)
    }
}
