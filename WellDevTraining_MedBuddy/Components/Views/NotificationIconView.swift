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
        backgroundColor = UIColor.white.withAlphaComponent(Constants.Opacity.op20)
        layer.cornerRadius = Constants.Radius.rd24
        clipsToBounds = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: Constants.Height.ht48),
            heightAnchor.constraint(equalToConstant: Constants.Height.ht48),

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
            iconImageView.widthAnchor.constraint(equalToConstant: Constants.Height.ht26),
            iconImageView.heightAnchor.constraint(equalToConstant: Constants.Height.ht26),
        ])
    }

    private func setupBadgeView() {
        badgeView.translatesAutoresizingMaskIntoConstraints = false
        badgeView.backgroundColor = .systemRed
        badgeView.layer.cornerRadius = Constants.Radius.rd10
        NSLayoutConstraint.activate([
            badgeView.topAnchor.constraint(equalTo: topAnchor, constant: -Constants.Padding.pd2),
            badgeView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Constants.Padding.pd2),
            badgeView.heightAnchor.constraint(equalToConstant: Constants.Padding.pd20),
            badgeView.widthAnchor.constraint(greaterThanOrEqualToConstant: Constants.Padding.pd20),
        ])
    }

    private func setupBadgeLabel() {
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        badgeLabel.textColor = .white
        badgeLabel.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft12)
        badgeLabel.textAlignment = .center
        badgeLabel.adjustsFontSizeToFitWidth = true
        NSLayoutConstraint.activate([
            badgeLabel.topAnchor.constraint(equalTo: badgeView.topAnchor),
            badgeLabel.bottomAnchor.constraint(equalTo: badgeView.bottomAnchor),
            badgeLabel.leadingAnchor.constraint(equalTo: badgeView.leadingAnchor, constant: Constants.Padding.pd4),
            badgeLabel.trailingAnchor.constraint(equalTo: badgeView.trailingAnchor, constant: -Constants.Padding.pd4)
        ])
    }
    
    func setNotificationCount(_ count: Int) {
        let count = max(0, count)
        badgeView.isHidden = count == 0
        badgeLabel.text = count > 99 ? "99+" : "\(count)"
    }
}
