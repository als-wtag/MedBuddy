import UIKit

class NotificationIconView: UIView {
    private let iconImageView = UIImageView()
    private let badgeView = UIView()
    private let badgeLabel = UILabel()
    
    init(notificationCount: Int = 0) {
        super.init(frame: .zero)
        setupView()
        setNotificationCount(notificationCount)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = UIColor.white.withAlphaComponent(0.16)
        layer.cornerRadius = 24
        clipsToBounds = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 48),
            heightAnchor.constraint(equalToConstant: 48),

        ])
        addSubViews()
        setupIconImageView()
        setupBadgeView()
        setupBadgeLabel()
    }
    
    private func addSubViews() {
        addSubview(iconImageView)
        addSubview(badgeView)
        badgeView.addSubview(badgeLabel)
    }
    
    private func setupIconImageView() {
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.image = UIImage(systemName: "bell")
        iconImageView.tintColor = .white
        iconImageView.contentMode = .scaleAspectFit
        NSLayoutConstraint.activate([
            iconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 26),
            iconImageView.heightAnchor.constraint(equalToConstant: 26),
        ])
    }

    private func setupBadgeView() {
        badgeView.translatesAutoresizingMaskIntoConstraints = false
        badgeView.backgroundColor = .systemRed
        badgeView.layer.cornerRadius = 10
        NSLayoutConstraint.activate([
            badgeView.topAnchor.constraint(equalTo: topAnchor, constant: -2),
            badgeView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 2),
            badgeView.heightAnchor.constraint(equalToConstant: 20),
            badgeView.widthAnchor.constraint(greaterThanOrEqualToConstant: 20),
        ])
    }

    private func setupBadgeLabel() {
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        badgeLabel.textColor = .white
        badgeLabel.font = UIFont.PlusJakartaSansBold(size: 12)
        badgeLabel.textAlignment = .center
        badgeLabel.adjustsFontSizeToFitWidth = true
        NSLayoutConstraint.activate([
            badgeLabel.topAnchor.constraint(equalTo: badgeView.topAnchor),
            badgeLabel.bottomAnchor.constraint(equalTo: badgeView.bottomAnchor),
            badgeLabel.leadingAnchor.constraint(equalTo: badgeView.leadingAnchor, constant: 4),
            badgeLabel.trailingAnchor.constraint(equalTo: badgeView.trailingAnchor, constant: -4)
        ])
    }
    
    func setNotificationCount(_ count: Int) {
        let count = max(0, count)
        badgeView.isHidden = count == 0
        badgeLabel.text = count > 99 ? "99+" : "\(count)"
    }
}
