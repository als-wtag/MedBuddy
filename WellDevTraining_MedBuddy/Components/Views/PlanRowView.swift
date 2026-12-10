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
            heightAnchor.constraint(equalToConstant: 80)
        ])
    }

    private func addSubviews() {
        addSubview(planIcon)
        addSubview(planInfoWrapper)
    }

    private func setupPlanIcon() {
        planIcon.translatesAutoresizingMaskIntoConstraints = false
        planIcon.image = UIImage.tablet1
        NSLayoutConstraint.activate([
            planIcon.heightAnchor.constraint(equalToConstant: 60),
            planIcon.widthAnchor.constraint(equalToConstant: 60),
            planIcon.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: 20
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
            statusBadge.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
        ])
    }

    private func setupPlanLabel() {
        planLabel.text = "Metformin"
        planLabel.font = UIFont.PlusJakartaSansRegular(size: 16)
        planLabel.numberOfLines = 1
        planLabel.lineBreakMode = .byTruncatingTail
        planLabel.translatesAutoresizingMaskIntoConstraints = false
    }

    private func setupPlanSublabel() {
        planSubLabel.text = "1 tablet - 9:00 AM"
        planSubLabel.numberOfLines = 1
        planSubLabel.lineBreakMode = .byTruncatingTail
        planSubLabel.font = UIFont.InterTightRegular(size: 14)
        planSubLabel.textColor = .darkGray
        planSubLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupPlanInfoWrapper() {
        setupStatusBadge()
        setupPlanLabel()
        setupPlanSublabel()

        planInfoWrapper.axis = .vertical
        planInfoWrapper.alignment = .fill
        planInfoWrapper.distribution = .fill
        planInfoWrapper.spacing = 4
        planInfoWrapper.translatesAutoresizingMaskIntoConstraints = false

        planInfoWrapper.addArrangedSubview(planLabel)
        planInfoWrapper.addArrangedSubview(planSubLabel)

        NSLayoutConstraint.activate([
            planInfoWrapper.leadingAnchor.constraint(
                equalTo: planIcon.trailingAnchor,
                constant: 24
            ),
            planInfoWrapper.trailingAnchor.constraint(
                lessThanOrEqualTo: statusBadge.leadingAnchor,
                constant: -12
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
        imageText: String = "tablet_1"
    ) {
        planLabel.text = title
        planSubLabel.text = subTitle
        planIcon.image = UIImage(named: imageText)
        
        if isActive {
            statusBadge.isHidden = false
        }
    }
}
