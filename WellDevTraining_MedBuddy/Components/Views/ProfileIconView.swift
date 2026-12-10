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
        backgroundColor = .profileAvatar
        layer.cornerRadius = Constants.Radius.rd24
        clipsToBounds = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: Constants.Height.ht48),
            heightAnchor.constraint(equalToConstant: Constants.Height.ht48),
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
        avatarLetterView.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft18)
        NSLayoutConstraint.activate([
            avatarLetterView.centerXAnchor.constraint(equalTo: centerXAnchor),
            avatarLetterView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
