import UIKit

final class PillTabBarView: UIView {
    
    private let tabsWrapperStack = UIStackView()
    private var medicineDetailTabButtons: [UIButton] = []
    private var selectedIndex: Int = 0
    private let containerBgColor = UIColor.systemGray5
    private let activeTabBgColor = UIColor.primary
    private let inactiveTextColor = UIColor.secondaryLabel
    private let containerPadding: CGFloat = Constants.Padding.pd4
    private let innerCornerRadius: CGFloat = Constants.Radius.rd12
    var onTabSelected: ((Int) -> Void)?
    
    init(titles: [String]) {
        super.init(frame: .zero)
        setupView()
        setupTabsWrapperStack()
        setupMedicineDetailTabButtons(titles: titles)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = containerBgColor
        layer.cornerRadius = innerCornerRadius + containerPadding
        layer.cornerCurve = .continuous
        clipsToBounds = true
        addSubviews()
    }
    
    private func addSubviews() {
        addSubview(tabsWrapperStack)
    }
    
    private func setupTabsWrapperStack() {
        tabsWrapperStack.axis = .horizontal
        tabsWrapperStack.distribution = .fillProportionally
        tabsWrapperStack.spacing = Constants.Padding.pd4
        tabsWrapperStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tabsWrapperStack.topAnchor.constraint(equalTo: topAnchor, constant: containerPadding),
            tabsWrapperStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -containerPadding),
            tabsWrapperStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: containerPadding),
            tabsWrapperStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -containerPadding)
        ])
    }
    
    private func setupMedicineDetailTabButtons(titles: [String]) {
        for (index, title) in titles.enumerated() {
            var config = UIButton.Configuration.plain()
            config.title = title
            config.cornerStyle = .fixed
            config.background.cornerRadius = innerCornerRadius
            config.contentInsets = NSDirectionalEdgeInsets(top: Constants.Padding.pd8, leading: Constants.Padding.pd14, bottom: Constants.Padding.pd8, trailing: Constants.Padding.pd14)
            
            var titleAttr = AttributedString(title)
            titleAttr.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft13)
            config.attributedTitle = titleAttr
            
            let button = UIButton(configuration: config)
            button.tag = index
            button.addTarget(self, action: #selector(didTapTabButton(_:)), for: .touchUpInside)
            
            medicineDetailTabButtons.append(button)
            tabsWrapperStack.addArrangedSubview(button)
        }
        updateSelection(animated: false)
    }
    
    @objc private func didTapTabButton(_ sender: UIButton) {
        guard sender.tag != selectedIndex else { return }
        selectedIndex = sender.tag
        updateSelection(animated: true)
        onTabSelected?(selectedIndex)
    }
    
    private func updateSelection(animated: Bool) {
        let updates = {
            for (index, button) in self.medicineDetailTabButtons.enumerated() {
                let isSelected = (index == self.selectedIndex)
                var config = button.configuration
                config?.background.backgroundColor = isSelected ? self.activeTabBgColor : .clear
                config?.baseForegroundColor = isSelected ? .systemBackground : self.inactiveTextColor
                
                if var attrTitle = config?.attributedTitle {
                    attrTitle.font = isSelected ? UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft13) : UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft13)
                    config?.attributedTitle = attrTitle
                }
                button.configuration = config
            }
        }
        
        if animated {
            UIView.animate(withDuration: 0.25, delay: 0, options: .curveEaseInOut, animations: updates)
        } else {
            updates()
        }
    }
}
