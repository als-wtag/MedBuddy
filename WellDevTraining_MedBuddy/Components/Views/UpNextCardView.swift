import UIKit

class UpNextCardView: UIView {
    private let wraperStack = UIStackView()
    private let headerStack = UIStackView()
    private let cardLabel = UILabel()
    private let seeAllButton = LinkButton(title: "Dog")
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
        addSubview(wraperStack)
    }
    
    private func setupWraperStack() {
        wraperStack.translatesAutoresizingMaskIntoConstraints = false
        wraperStack.axis = .vertical
        NSLayoutConstraint.activate([
            wraperStack.topAnchor.constraint(equalTo: topAnchor, constant: Constants.Padding.pd20),
            wraperStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd20),
            wraperStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.Padding.pd20),
            wraperStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.Padding.pd20),
        ])
        wraperStack.addArrangedSubview(headerStack)
        wraperStack.addArrangedSubview(medicineInfo)
        wraperStack.addArrangedSubview(actionButtonsStack)
        wraperStack.spacing = Constants.Padding.pd12
    }
    
    private func setupTopStack() {
        cardLabel.text = "Up Next"
        cardLabel.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft21)
        headerStack.translatesAutoresizingMaskIntoConstraints = false
        headerStack.axis = .horizontal
        headerStack.addArrangedSubview(cardLabel)
        headerStack.addArrangedSubview(seeAllButton)
        seeAllButton.configure(title: "1 of 3", systemImageName: "arrow.up.forward" )
        headerStack.alignment = .center
        headerStack.distribution = .equalSpacing
        headerStack.heightAnchor.constraint(equalToConstant: Constants.Height.ht24).isActive = true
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
