import UIKit

enum ViewState {
    case empty
    case populated
}

class UpNextCardView: UIView {
    private var currentState: ViewState = .empty

    private let containerView = UIView()
    private let contentWrapperStack = UIStackView()

    private let nextMedicineHeadingStack = UIStackView()
    private let nextMedicineCardLabel = UILabel()
    private let seeAllNextMedicinesButton = LinkButton()
    private let medicineInfo = MedicineRowView()

    private let actionButtonsStack = UIStackView()
    let takeNowButton = FilledButton()
    let skipButton = FilledButton(style: .secondary)

    private let emptyStateStack = UIStackView()
    private let emptyStateIconWrapper = UIView()
    private let emptyStateIcon = UIImageView()
    private let emptyStateTitle = UILabel()
    private let emptyStateSubtitle = UILabel()

    init() {
        super.init(frame: .zero)
        constructView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func constructView() {
        setupView()
        addSubviews()
        setupTopStack()
        setupActionButtonsStack()
        setupWrapperStack()
        setupEmptyState()
        showEmptyState()
    }

    private func setupView() {
        addSubview(containerView)
        translatesAutoresizingMaskIntoConstraints = false
        containerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
        containerView.backgroundColor = .medbuddyPrimaryCardBackground
        containerView.layer.cornerRadius = Constants.Radius.rd12
        containerView.layer.borderColor = UIColor.medbuddyPrimaryCardBorder.cgColor
        containerView.layer.borderWidth = Constants.StrokeWidth.st1
    }

    private func addSubviews() {
        containerView.addSubview(contentWrapperStack)
    }

    private func setupWrapperStack() {
        contentWrapperStack.translatesAutoresizingMaskIntoConstraints = false
        contentWrapperStack.axis = .vertical
        contentWrapperStack.spacing = Constants.Padding.pd12
        NSLayoutConstraint.activate([
            contentWrapperStack.topAnchor.constraint(
                equalTo: containerView.topAnchor,
                constant: Constants.Padding.pd20
            ),
            contentWrapperStack.leadingAnchor.constraint(
                equalTo: containerView.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            contentWrapperStack.trailingAnchor.constraint(
                equalTo: containerView.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            contentWrapperStack.bottomAnchor.constraint(
                equalTo: containerView.bottomAnchor,
                constant: -Constants.Padding.pd20
            ),
        ])
        contentWrapperStack.addArrangedSubview(nextMedicineHeadingStack)
        contentWrapperStack.addArrangedSubview(medicineInfo)
        contentWrapperStack.addArrangedSubview(actionButtonsStack)
    }

    private func setupTopStack() {
        nextMedicineCardLabel.text = String(localized: "Up Next")
        nextMedicineCardLabel.font = UIFont.PlusJakartaSansRegular(
            size: Constants.FontSize.ft21
        )
        nextMedicineHeadingStack.axis = .horizontal
        nextMedicineHeadingStack.alignment = .center
        nextMedicineHeadingStack.distribution = .equalSpacing
        nextMedicineHeadingStack.addArrangedSubview(nextMedicineCardLabel)
        nextMedicineHeadingStack.addArrangedSubview(seeAllNextMedicinesButton)
        nextMedicineHeadingStack.heightAnchor.constraint(
            equalToConstant: Constants.Height.ht24
        ).isActive = true
    }

    private func setupActionButtonsStack() {
        actionButtonsStack.axis = .horizontal
        actionButtonsStack.spacing = Constants.Padding.pd12
        actionButtonsStack.distribution = .fillEqually
        takeNowButton.configure(
            title: String(localized: "Take Now"),
            systemImageName: "checkmark"
        )
        skipButton.configure(
            title: String(localized: "Skip Once"),
            systemImageName: "chevron.right.dotted.chevron.right"
        )
        actionButtonsStack.addArrangedSubview(takeNowButton)
        actionButtonsStack.addArrangedSubview(skipButton)
    }

    private func setupEmptyState() {
        emptyStateStack.axis = .vertical
        emptyStateStack.alignment = .center
        emptyStateStack.spacing = Constants.Padding.pd8
        emptyStateStack.translatesAutoresizingMaskIntoConstraints = false
        emptyStateIconWrapper.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.12)
        emptyStateIconWrapper.layer.cornerRadius = Constants.Radius.rd28
        emptyStateIconWrapper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            emptyStateIconWrapper.widthAnchor.constraint(equalToConstant: Constants.Height.ht56),
            emptyStateIconWrapper.heightAnchor.constraint(equalToConstant: Constants.Height.ht56),
        ])
        emptyStateIcon.image = UIImage(systemName: "checkmark")
        emptyStateIcon.tintColor = .systemGreen
        emptyStateIcon.contentMode = .scaleAspectFit
        emptyStateIcon.preferredSymbolConfiguration =
            UIImage.SymbolConfiguration(
                pointSize: Constants.ImageSize.im24,
                weight: .bold
            )
        emptyStateIcon.translatesAutoresizingMaskIntoConstraints = false
        emptyStateIconWrapper.addSubview(emptyStateIcon)
        NSLayoutConstraint.activate([
            emptyStateIcon.centerXAnchor.constraint(
                equalTo: emptyStateIconWrapper.centerXAnchor
            ),
            emptyStateIcon.centerYAnchor.constraint(
                equalTo: emptyStateIconWrapper.centerYAnchor
            ),
        ])
        emptyStateTitle.text = String(localized: "No medications today")
        emptyStateTitle.font = UIFont.PlusJakartaSansMedium(
            size: Constants.FontSize.ft18
        )
        emptyStateTitle.textColor = .medbuddyPrimaryLabel
        emptyStateTitle.textAlignment = .center
        emptyStateSubtitle.text = String(localized: "You're all caught up! Enjoy your day.")
        emptyStateSubtitle.font = UIFont.PlusJakartaSansRegular(
            size: Constants.FontSize.ft15
        )
        emptyStateSubtitle.textColor = .medbuddySecondaryLabel
        emptyStateSubtitle.textAlignment = .center
        emptyStateSubtitle.numberOfLines = 0
        emptyStateStack.addArrangedSubview(emptyStateIconWrapper)
        emptyStateStack.addArrangedSubview(emptyStateTitle)
        emptyStateStack.addArrangedSubview(emptyStateSubtitle)
        containerView.addSubview(emptyStateStack)
        NSLayoutConstraint.activate([
            emptyStateStack.centerXAnchor.constraint(
                equalTo: containerView.centerXAnchor
            ),
            emptyStateStack.centerYAnchor.constraint(
                equalTo: containerView.centerYAnchor
            ),
            emptyStateStack.leadingAnchor.constraint(
                greaterThanOrEqualTo: containerView.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            emptyStateStack.trailingAnchor.constraint(
                lessThanOrEqualTo: containerView.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
        ])
    }

    private func showEmptyState() {
        currentState = .empty
        contentWrapperStack.isHidden = true
        emptyStateStack.isHidden = false
    }

    private func showPopulatedState() {
        currentState = .populated
        emptyStateStack.isHidden = true
        contentWrapperStack.isHidden = false
        containerView.backgroundColor = .systemBackground
    }

    private func transitionToState(_ newState: ViewState, animated: Bool = false) {
        let isSameState = currentState == newState

        if isSameState && newState == .empty {
            return
        }

        currentState = newState

        let incomingView =
            newState == .empty
            ? emptyStateStack
            : contentWrapperStack

        let outgoingView =
            newState == .empty
            ? contentWrapperStack
            : emptyStateStack
        
        if !animated {
            outgoingView.isHidden = true
            incomingView.isHidden = false
            return
        }

        let width = containerView.bounds.width

        incomingView.isHidden = false
        incomingView.transform = CGAffineTransform(translationX: width, y: 0)

        UIView.animate(
            withDuration: 0.65,
            delay: 0,
            options: [.curveEaseInOut, .beginFromCurrentState],
            animations: {
                outgoingView.transform = CGAffineTransform(
                    translationX: -width,
                    y: 0
                )
                incomingView.transform = .identity
            },
            completion: { _ in
                outgoingView.isHidden = true
                outgoingView.transform = .identity
                incomingView.transform = .identity
            }
        )
    }

    func configure(
        brandName: String,
        genericName: String?,
        strength: String?,
        dosage: String?,
        timeStr: String?,
        todaysProgressStr: String,
        animated: Bool = false
    ) {
        medicineInfo.configure(
            brandName: brandName,
            genericName: genericName,
            strength: strength,
            scheduleInfo: "\(dosage ?? "") - \(timeStr ?? "")"
        )
        seeAllNextMedicinesButton.configure(
            title: todaysProgressStr,
            systemImageName: "arrow.up.forward"
        )

        transitionToState(.populated, animated: animated)
    }

    func setEmptyState(animated: Bool = false) {
        guard currentState != .empty else { return }
        transitionToState(.empty, animated: animated)
    }
}
