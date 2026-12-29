import UIKit

class PlanRowView: UIView {
    private let planIcon = UIImageView()
    private let planInfoWrapper = UIStackView()
    private let statusBadge = StatusBadgeView()
    private let planLabel = UILabel()
    private let planSubLabel = UILabel()

    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupPlanIcon()
        setupPlanInfoWrapper()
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
        addSubview(planIcon)
        addSubview(planInfoWrapper)
    }

    private func setupPlanIcon() {
        planIcon.translatesAutoresizingMaskIntoConstraints = false
        planIcon.image = UIImage.tablet
        NSLayoutConstraint.activate([
            planIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht60),
            planIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht60),
            planIcon.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            planIcon.centerYAnchor.constraint(equalTo: centerYAnchor),
        ])
    }
    
    private func setupStatusBadge() {
        statusBadge.configure(text: "Active", style: .success)
        statusBadge.translatesAutoresizingMaskIntoConstraints = false
        statusBadge.isHidden = true
        addSubview(statusBadge)
        NSLayoutConstraint.activate([
            statusBadge.centerYAnchor.constraint(equalTo: centerYAnchor),
            statusBadge.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.Padding.pd12),
        ])
    }

    private func setupPlanLabel() {
        planLabel.text = "Metformin"
        planLabel.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft16)
        planLabel.numberOfLines = Constants.NumberOfLines.ln1
        planLabel.lineBreakMode = .byTruncatingTail
        planLabel.translatesAutoresizingMaskIntoConstraints = false
    }

    private func setupPlanSublabel() {
        planSubLabel.text = "1 tablet - 9:00 AM"
        planSubLabel.numberOfLines = Constants.NumberOfLines.ln1
        planSubLabel.lineBreakMode = .byTruncatingTail
        planSubLabel.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft14)
        planSubLabel.textColor = .medbuddySecondaryLabel
        planSubLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupPlanInfoWrapper() {
        setupStatusBadge()
        setupPlanLabel()
        setupPlanSublabel()

        planInfoWrapper.axis = .vertical
        planInfoWrapper.alignment = .fill
        planInfoWrapper.distribution = .fill
        planInfoWrapper.spacing = Constants.Padding.pd4
        planInfoWrapper.translatesAutoresizingMaskIntoConstraints = false

        planInfoWrapper.addArrangedSubview(planLabel)
        planInfoWrapper.addArrangedSubview(planSubLabel)

        NSLayoutConstraint.activate([
            planInfoWrapper.leadingAnchor.constraint(
                equalTo: planIcon.trailingAnchor,
                constant: Constants.Padding.pd24
            ),
            planInfoWrapper.trailingAnchor.constraint(
                lessThanOrEqualTo: statusBadge.leadingAnchor,
                constant: -Constants.Padding.pd12
            ),
            planInfoWrapper.centerYAnchor.constraint(
                equalTo: centerYAnchor
            )
        ])
    }

    func configure(
        title: String,
        subTitle: String,
        isActive: Bool,
        imageText: String = "tablet"
    ) {
        planLabel.text = title
        planSubLabel.text = subTitle
        planIcon.image = UIImage(named: imageText)
        
        if isActive {
            statusBadge.isHidden = false
        }
    }
}
