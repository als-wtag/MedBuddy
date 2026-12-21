import UIKit

enum ContentType {
    case medicine
    case reminder
}

class MedicineRowView: UIView {
    private let medicineIcon = UIImageView()
    private let medicineInfoWrapper = UIStackView()
    private let medicineStrengthLabel = UILabel()
    private let medicineBrandNameWrapper = UIStackView()
    private let medicineLabel = UILabel()
    private let medicineSubLabel = UILabel()
    private let contentType: ContentType
    private let reminderItem: ReminderItem?
    
    init(contentType: ContentType = .medicine, reminderItem: ReminderItem? = nil) {
        self.contentType = contentType
        self.reminderItem = reminderItem
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupMedicineIcon()
        setupMedicineLabel()
        setupStrengthLabel()
        setupBrandNameWrapper()
        setupMedicineSubLabel()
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
        medicineStrengthLabel.text = "500 mg"
        medicineStrengthLabel.textAlignment = .left
        medicineStrengthLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft12)
        medicineStrengthLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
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
        medicineBrandNameWrapper.axis = .horizontal
        medicineBrandNameWrapper.alignment = .firstBaseline
        medicineBrandNameWrapper.distribution = .fill
        medicineBrandNameWrapper.spacing = Constants.Padding.pd8
        medicineBrandNameWrapper.translatesAutoresizingMaskIntoConstraints = false
        medicineBrandNameWrapper.addArrangedSubview(medicineLabel)
        medicineBrandNameWrapper.addArrangedSubview(medicineStrengthLabel)
    }

    func addReminderDayBadges(days: [Weekday]) {
        let reminderDaysWrapper = UIStackView()
        reminderDaysWrapper.axis = .horizontal
        reminderDaysWrapper.translatesAutoresizingMaskIntoConstraints = false
        reminderDaysWrapper.distribution = .equalCentering
        reminderDaysWrapper.alignment = .center
        reminderDaysWrapper.spacing = Constants.Padding.pd8

        for day in Weekday.allCases {
            let dayBadge = StatusBadgeView()
            dayBadge.configure(text: day.shortName, style: days.contains(day) ? .info : .neutral)

            dayBadge.contentInsets = UIEdgeInsets(
                top: Constants.Padding.pd3,
                left: Constants.Padding.pd4,
                bottom: Constants.Padding.pd3,
                right: Constants.Padding.pd4
            )
            dayBadge.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft10)
            dayBadge.textAlignment = .center
            dayBadge.clipsToBounds = false
            reminderDaysWrapper.addArrangedSubview(dayBadge)
        }
        medicineInfoWrapper.addArrangedSubview(reminderDaysWrapper)
    }
    
    private func setupMedicineTextWraper() {
        medicineInfoWrapper.axis = .vertical
        medicineInfoWrapper.alignment = .leading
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
            medicineInfoWrapper.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),
        ])
        if contentType == .reminder, let reminderItem {
            addReminderDayBadges(days: reminderItem.schedule.weekdays)
            let dayBadge = StatusBadgeView()
            let reminderTimeString = String(
                format: "%2d:%02d%@",
                (reminderItem.schedule.time.hour! % 12 == 0 ? 12 : reminderItem.schedule.time.hour! % 12),
                reminderItem.schedule.time.minute!,
                reminderItem.schedule.time.hour! >= 12 ? "PM" : "AM"
            )
            dayBadge.configure(text: reminderTimeString, style: .info)
            dayBadge.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft10)
            dayBadge.translatesAutoresizingMaskIntoConstraints = false
            addSubview(dayBadge)
            NSLayoutConstraint.activate([
                dayBadge.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.Padding.pd4),
                dayBadge.centerYAnchor.constraint(equalTo: centerYAnchor),
                medicineInfoWrapper.trailingAnchor.constraint(equalTo: dayBadge.leadingAnchor)
            ])
        }
    }

    func configure(
        title: String,
        subTitle: String?,
        strength: String?,
        imageText: String = "tablet"
    ) {
        medicineStrengthLabel.text = strength
        medicineLabel.text = title
        medicineSubLabel.text = subTitle
        medicineIcon.image = UIImage(named: imageText)
    }
}
