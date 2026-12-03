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
            heightAnchor.constraint(equalToConstant: Constants.Height.ht60)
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
        greetingText.textColor = UIColor.white
        greetingText.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft25)
        greetingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            greetingText.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            greetingText.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd12)
        ])
    }
    
    private func setupStatusMessage() {
        statusMessage.text = "You have 2 medications today"
        statusMessage.textColor = UIColor.white
        statusMessage.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft15)
        statusMessage.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            statusMessage.topAnchor.constraint(equalTo: greetingText.bottomAnchor, constant: 0),
            statusMessage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd12)
        ])
    }
    
    private func setupProfileIcon() {
        profileIcon.isUserInteractionEnabled = true
        NSLayoutConstraint.activate([
            profileIcon.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            profileIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.Padding.pd12)
        ])
    }
    
    private func setupStatusMessage() {
        statusMessage.text = "You have 2 medications today"
        statusMessage.textColor = UIColor(hex: "#FFFFFF")
        statusMessage.font = UIFont.PlusJakartaSansRegular(size: 15)
        statusMessage.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            notificationIcon.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            notificationIcon.trailingAnchor.constraint(equalTo: profileIcon.leadingAnchor, constant: -Constants.Padding.pd12)
        ])
    }
    
    func configure(text: String, fontSize: Double = Constants.FontSize.ft25, notificationCount: Int = 30, profileTapAction: UITapGestureRecognizer) {
        greetingText.text = text
        greetingText.textColor = UIColor.white
        greetingText.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft25)
        notificationIcon.setNotificationCount(notificationCount)
        profileIcon.addGestureRecognizer(profileTapAction)
    }
}
