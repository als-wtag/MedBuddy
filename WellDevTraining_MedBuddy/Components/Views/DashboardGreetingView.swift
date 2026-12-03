import UIKit

class DashboardGreetingView: UIView {
    private let greetingText = UILabel()
    private let statusMessage = UILabel()
    private let notificationIcon = NotificationIconView(notificationCount: 5)
    private let profileIcon = ProfileIconView()
    
    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupGreetingText()
        setupStatusMessage()
        setupProfileIcon()
        setupNotificationIcon()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    private func addSubviews() {
        addSubview(greetingText)
        addSubview(statusMessage)
        addSubview(notificationIcon)
        addSubview(profileIcon)
    }
    
    private func setupGreetingText() {
        greetingText.text = "Hello,\nSarowar!"
        greetingText.textColor = UIColor(hex: "#FFFFFF")
        greetingText.font = UIFont.PlusJakartaSansBold(size: 25)
        greetingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            greetingText.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            greetingText.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12)
        ])
    }
    
    private func setupStatusMessage() {
        statusMessage.text = "You have 2 medications today"
        statusMessage.textColor = UIColor(hex: "#FFFFFF")
        statusMessage.font = UIFont.PlusJakartaSansRegular(size: 15)
        statusMessage.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            statusMessage.topAnchor.constraint(equalTo: greetingText.bottomAnchor, constant: 0),
            statusMessage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12)
        ])
    }
    
    private func setupProfileIcon() {
        profileIcon.isUserInteractionEnabled = true
        NSLayoutConstraint.activate([
            profileIcon.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            profileIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12)
        ])
    }
    
    private func setupNotificationIcon() {
        NSLayoutConstraint.activate([
            notificationIcon.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            notificationIcon.trailingAnchor.constraint(equalTo: profileIcon.leadingAnchor, constant: -12)
        ])
    }
    
    func configure(text: String, colorHex: String = "#FFFFFF", fontSize: Float = 25, notificationCount: Int = 30, profileTapAction: UITapGestureRecognizer) {
        greetingText.text = text
        greetingText.textColor = UIColor(hex: colorHex)
        greetingText.font = UIFont.PlusJakartaSansBold(size: 25)
        notificationIcon.setNotificationCount(notificationCount)
        profileIcon.addGestureRecognizer(profileTapAction)
    }
}
