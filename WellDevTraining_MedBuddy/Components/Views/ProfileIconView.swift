import UIKit

class ProfileIconView: UIImageView {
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
    }
    
    private func setupAvatarLetterView(lettersStr: String) {
        profileAvatarLetterView.translatesAutoresizingMaskIntoConstraints = false
        profileAvatarLetterView.text = lettersStr
        profileAvatarLetterView.textColor = .white
        profileAvatarLetterView.font = UIFont.PlusJakartaSansBold(size: Constants.FontSize.ft18)
        NSLayoutConstraint.activate([
            profileAvatarLetterView.centerXAnchor.constraint(equalTo: centerXAnchor),
            profileAvatarLetterView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    func configure(userProfile: UserProfile?, tapAction: UIGestureRecognizer) {
        if let userProfile {
            if let profileImage = userProfile.profileImage {
                self.image = UIImage(data: profileImage)
            }
            addSubview(profileAvatarLetterView)
            setupAvatarLetterView(lettersStr: "\(userProfile.firstName.prefix(1))\(userProfile.lastName?.prefix(1) ?? "")")
        }
        addGestureRecognizer(tapAction)
    }
}
