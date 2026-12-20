import UIKit

class UpNextCardView: UIView {
    private let contentWrapperStack = UIStackView()
    private let nextMedicineHeadingStack = UIStackView()
    private let nextMedicineCardLabel = UILabel()
    private let seeAllNextMedicinesButton = LinkButton()
    private let medicineInfo = MedicineRowView()
    private let actionButtonsStack = UIStackView()
    
    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupTopStack()
        setupActionButtonsStack()
        setupWraperStack()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = .systemBackground
        layer.cornerRadius = Constants.Radius.rd10
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func addSubviews() {
        addSubview(contentWrapperStack)
    }
    
    private func setupWraperStack() {
        contentWrapperStack.translatesAutoresizingMaskIntoConstraints = false
        contentWrapperStack.axis = .vertical
        NSLayoutConstraint.activate([
            contentWrapperStack.topAnchor.constraint(equalTo: topAnchor, constant: Constants.Padding.pd20),
            contentWrapperStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd20),
            contentWrapperStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.Padding.pd20),
            contentWrapperStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.Padding.pd20),
        ])
        contentWrapperStack.addArrangedSubview(nextMedicineHeadingStack)
        contentWrapperStack.addArrangedSubview(medicineInfo)
        contentWrapperStack.addArrangedSubview(actionButtonsStack)
        contentWrapperStack.spacing = Constants.Padding.pd12
    }
    
    private func setupTopStack() {
        nextMedicineCardLabel.text = "Up Next"
        nextMedicineCardLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft21)
        nextMedicineHeadingStack.translatesAutoresizingMaskIntoConstraints = false
        nextMedicineHeadingStack.axis = .horizontal
        nextMedicineHeadingStack.addArrangedSubview(nextMedicineCardLabel)
        nextMedicineHeadingStack.addArrangedSubview(seeAllNextMedicinesButton)
        seeAllNextMedicinesButton.configure(title: "1 of 3", systemImageName: "arrow.up.forward" )
        nextMedicineHeadingStack.alignment = .center
        nextMedicineHeadingStack.distribution = .equalSpacing
        nextMedicineHeadingStack.heightAnchor.constraint(equalToConstant: Constants.Height.ht24).isActive = true
    }

    private func setupActionButtonsStack() {
        actionButtonsStack.axis = .horizontal
        actionButtonsStack.translatesAutoresizingMaskIntoConstraints = false
        let takeNowButton = FilledButton()
        takeNowButton.configure(title: "Take Now", systemImageName: "checkmark")
        let skipButton = FilledButton(style: .secondary)
        skipButton.configure(title: "Skip Once", systemImageName: "chevron.right.dotted.chevron.right")
        actionButtonsStack.addArrangedSubview(takeNowButton)
        actionButtonsStack.addArrangedSubview(skipButton)
        actionButtonsStack.spacing = Constants.Padding.pd12
    }
}
