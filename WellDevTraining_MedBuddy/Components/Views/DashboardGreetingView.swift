import UIKit

class DashboardGreetingView: UIView {

    private let greetingText = UILabel()
    private let notificationIcon = NotificationIconView(notificationCount: 5)
    
    init() {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: Constants.Height.ht60)
        ])
        addSubviews()
        setupGreetingText()
        setupNotificationIcon()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews() {
        addSubview(greetingText)
        addSubview(notificationIcon)
    }
    
    private func setupGreetingText() {
        let helloStr = String(localized: "Hello")
        let nameStr = String(localized: "Minhaj")
        greetingText.text = "\(helloStr),\n\(nameStr)!"
        greetingText.numberOfLines = Constants.NumberOfLines.ln2
        greetingText.textColor = .label
        greetingText.font = UIFont.systemFont(ofSize: Constants.FontSize.ft25, weight: .bold)
        greetingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            greetingText.topAnchor.constraint(equalTo: topAnchor),
            greetingText.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd12)
        ])
    }
    
    func configure(text: String, color: UIColor = .label, fontSize: Double = Constants.FontSize.ft25) {
        greetingText.text = text
        greetingText.textColor = color
        greetingText.font = UIFont.systemFont(ofSize: CGFloat(fontSize), weight: .bold)
    }
}
