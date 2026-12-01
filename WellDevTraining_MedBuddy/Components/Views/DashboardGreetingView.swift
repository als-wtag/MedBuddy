import UIKit

class DashboardGreetingView: UIView {

    private let greetingText = UILabel()
    private let notificationIcon = NotificationIconView(notificationCount: 5)
    
    init() {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 60)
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
        greetingText.text = "Hello,\nSarowar!"
        greetingText.numberOfLines = 2
        greetingText.textColor = UIColor(hex: "#FFFFFF")
        greetingText.font = UIFont.PlusJakartaSansBold(size: 25)
        greetingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            greetingText.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            greetingText.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12)
        ])
    }
    
    private func setupNotificationIcon() {
        NSLayoutConstraint.activate([
            notificationIcon.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            notificationIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12)
        ])
    }
    
    func configure(text: String, colorHex: String = "#FFFFFF", fontSize: Float = 25, notificationCount: Int = 30) {
        greetingText.text = text
        greetingText.textColor = UIColor(hex: colorHex)
        greetingText.font = UIFont.PlusJakartaSansBold(size: 25)
        notificationIcon.setNotificationCount(notificationCount)
    }
}
