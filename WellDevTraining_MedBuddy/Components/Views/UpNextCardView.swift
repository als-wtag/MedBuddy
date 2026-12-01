import UIKit

class UpNextCardView: UIView {
    private let wraperStack = UIStackView()
    private let headerStack = UIStackView()
    private let cardLabel = UILabel()
    private let seeAllButton = LinkButton(title: "1 of 3")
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
        layer.cornerRadius = 10
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func addSubviews() {
        addSubview(wraperStack)
    }
    
    private func setupWraperStack() {
        wraperStack.translatesAutoresizingMaskIntoConstraints = false
        wraperStack.axis = .vertical
        NSLayoutConstraint.activate([
            wraperStack.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            wraperStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            wraperStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            wraperStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20),
        ])
        wraperStack.addArrangedSubview(headerStack)
        wraperStack.addArrangedSubview(medicineInfo)
        wraperStack.addArrangedSubview(actionButtonsStack)
        wraperStack.spacing = 12
    }
    
    private func setupTopStack() {
        cardLabel.text = "Up Next"
        cardLabel.font = UIFont.PlusJakartaSansRegular(size: 21)
        headerStack.translatesAutoresizingMaskIntoConstraints = false
        headerStack.axis = .horizontal
        headerStack.addArrangedSubview(cardLabel)
        headerStack.addArrangedSubview(seeAllButton)
        seeAllButton.configure(image: UIImage(systemName: "arrow.up.forward"))
        headerStack.alignment = .center
        headerStack.distribution = .equalSpacing
        headerStack.heightAnchor.constraint(equalToConstant: 24).isActive = true
    }

    private func setupActionButtonsStack() {
        actionButtonsStack.axis = .horizontal
        actionButtonsStack.translatesAutoresizingMaskIntoConstraints = false
        let takeNowButton = PrimaryButton(title: "Take Now", systemImageName: "checkmark")
        let skipButton = SecondaryButton(title: "Skip Once", systemImageName: "chevron.right.dotted.chevron.right")
        actionButtonsStack.addArrangedSubview(takeNowButton)
        actionButtonsStack.addArrangedSubview(skipButton)
        actionButtonsStack.spacing = 12
    }
}
