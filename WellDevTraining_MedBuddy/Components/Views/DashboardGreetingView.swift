import UIKit

class DashboardGreetingView: UIView {
    private let dashboardGreetingText = UILabel()
    private let dashboardStatusMessage = UILabel()
    private let dashboardNotificationIcon = NotificationIconView()
    private let dashboardProfileIcon = ProfileIconView()
    
    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupDashboardGreetingText()
        setupDashboardStatusMessage()
        setupDashboardProfileIcon()
        setupDashboardNotificationIcon()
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
        addSubview(dashboardGreetingText)
        addSubview(dashboardStatusMessage)
        addSubview(dashboardNotificationIcon)
        addSubview(dashboardProfileIcon)
    }
    
    private func setupDashboardGreetingText() {
        dashboardGreetingText.text = "Hello,\nSarowar!"
        dashboardGreetingText.textColor = UIColor.white
        dashboardGreetingText.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft25)
        dashboardGreetingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            dashboardGreetingText.topAnchor.constraint(equalTo: topAnchor),
            dashboardGreetingText.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd12)
        ])
    }
    
    private func setupDashboardStatusMessage() {
        dashboardStatusMessage.text = "You have 2 medications today"
        dashboardStatusMessage.textColor = UIColor.white
        dashboardStatusMessage.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft15)
        dashboardStatusMessage.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            dashboardStatusMessage.topAnchor.constraint(equalTo: dashboardGreetingText.bottomAnchor),
            dashboardStatusMessage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd12)
        ])
    }
    
    private func setupDashboardProfileIcon() {
        dashboardProfileIcon.isUserInteractionEnabled = true
        NSLayoutConstraint.activate([
            dashboardProfileIcon.topAnchor.constraint(equalTo: topAnchor),
            dashboardProfileIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.Padding.pd12)
        ])
    }
    
    private func setupDashboardNotificationIcon() {
        NSLayoutConstraint.activate([
            dashboardNotificationIcon.topAnchor.constraint(equalTo: topAnchor),
            dashboardNotificationIcon.trailingAnchor.constraint(equalTo: dashboardProfileIcon.leadingAnchor, constant: -Constants.Padding.pd12)
        ])
    }
    
    func configure(text: String, fontSize: Double = Constants.FontSize.ft25, todaysMedicationRemaining: Int = 0, notificationCount: Int = 30, profileTapAction: UITapGestureRecognizer) {
        dashboardGreetingText.text = text
        dashboardGreetingText.textColor = UIColor.white
        dashboardGreetingText.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft25)
        dashboardStatusMessage.text = "You have \(todaysMedicationRemaining) medications today"
        dashboardNotificationIcon.setNotificationCount(notificationCount)
        dashboardProfileIcon.addGestureRecognizer(profileTapAction)
    }
}
