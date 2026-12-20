import UIKit

class ProfileIconView: UIView {
    private let profileAvatarLetterView = UILabel()
    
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
        addSubview(profileAvatarLetterView)
    }
    
    private func setupAvatarLetterView() {
        profileAvatarLetterView.translatesAutoresizingMaskIntoConstraints = false
        profileAvatarLetterView.text = "SM"
        profileAvatarLetterView.textColor = .white
        profileAvatarLetterView.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft18)
        NSLayoutConstraint.activate([
            profileAvatarLetterView.centerXAnchor.constraint(equalTo: centerXAnchor),
            profileAvatarLetterView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
