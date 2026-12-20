import UIKit

class NotificationIconView: UIView {
    private let notificationIconImageView = UIImageView()
    private let notificationBadgeView = UIView()
    private let notificationBadgeLabel = UILabel()
    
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
        addSubview(notificationIconImageView)
        addSubview(notificationBadgeView)
        notificationBadgeView.addSubview(notificationBadgeLabel)
    }
    
    private func setupIconImageView() {
        notificationIconImageView.translatesAutoresizingMaskIntoConstraints = false
        notificationIconImageView.image = UIImage(systemName: "bell")
        notificationIconImageView.tintColor = .white
        notificationIconImageView.contentMode = .scaleAspectFit
        NSLayoutConstraint.activate([
            notificationIconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            notificationIconImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            notificationIconImageView.widthAnchor.constraint(equalToConstant: Constants.Height.ht26),
            notificationIconImageView.heightAnchor.constraint(equalToConstant: Constants.Height.ht26),
        ])
    }

    private func setupBadgeView() {
        notificationBadgeView.translatesAutoresizingMaskIntoConstraints = false
        notificationBadgeView.backgroundColor = .systemRed
        notificationBadgeView.layer.cornerRadius = Constants.Radius.rd10
        NSLayoutConstraint.activate([
            notificationBadgeView.topAnchor.constraint(equalTo: topAnchor, constant: -Constants.Padding.pd2),
            notificationBadgeView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Constants.Padding.pd2),
            notificationBadgeView.heightAnchor.constraint(equalToConstant: Constants.Padding.pd20),
            notificationBadgeView.widthAnchor.constraint(greaterThanOrEqualToConstant: Constants.Padding.pd20),
        ])
    }

    private func setupBadgeLabel() {
        notificationBadgeLabel.translatesAutoresizingMaskIntoConstraints = false
        notificationBadgeLabel.textColor = .white
        notificationBadgeLabel.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft12)
        notificationBadgeLabel.textAlignment = .center
        notificationBadgeLabel.adjustsFontSizeToFitWidth = true
        NSLayoutConstraint.activate([
            notificationBadgeLabel.topAnchor.constraint(equalTo: notificationBadgeView.topAnchor),
            notificationBadgeLabel.bottomAnchor.constraint(equalTo: notificationBadgeView.bottomAnchor),
            notificationBadgeLabel.leadingAnchor.constraint(equalTo: notificationBadgeView.leadingAnchor, constant: Constants.Padding.pd4),
            notificationBadgeLabel.trailingAnchor.constraint(equalTo: notificationBadgeView.trailingAnchor, constant: -Constants.Padding.pd4)
        ])
    }
    
    func setNotificationCount(_ count: Int) {
        let count = max(0, count)
        notificationBadgeView.isHidden = count == 0
        notificationBadgeLabel.text = count > 99 ? "99+" : "\(count)"
    }
}
