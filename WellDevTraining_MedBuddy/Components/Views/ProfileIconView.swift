import UIKit

class ProfileIconView: UIView {
    private let avatarLetterView = UILabel()
    
    init(notificationCount: Int = 0) {
        super.init(frame: .zero)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = UIColor(hex: "#76c457")
        layer.cornerRadius = 24
        clipsToBounds = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 48),
            heightAnchor.constraint(equalToConstant: 48),
        ])
        addSubViews()
        setupAvatarLetterView()
    }
    
    private func addSubViews() {
        addSubview(avatarLetterView)
    }
    
    private func setupAvatarLetterView() {
        avatarLetterView.translatesAutoresizingMaskIntoConstraints = false
        avatarLetterView.text = "SM"
        avatarLetterView.textColor = .white
        avatarLetterView.font = UIFont.PlusJakartaSansBold(size: 18)
        NSLayoutConstraint.activate([
            avatarLetterView.centerXAnchor.constraint(equalTo: centerXAnchor),
            avatarLetterView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
