import UIKit

final class PrimaryButton: UIButton {

    init(title: String, systemImageName: String? = nil) {
        super.init(frame: .zero)
        setupConfiguration(title: title, systemImageName: systemImageName)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    private func setupConfiguration(title: String, systemImageName: String?) {
        var config = UIButton.Configuration.filled()
        var attributedTitle = AttributedString(title)
        attributedTitle.font = UIFont.systemFont(ofSize: filledButtonTitleFontSize, weight: .semibold)
        config.attributedTitle = attributedTitle
        config.image = UIImage(systemName: systemImageName ?? "")
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(
            pointSize: filledButtonImageSize,
            weight: .regular,
            scale: .default
        )
        config.imagePlacement = .leading
        config.imagePadding = filledButtonImagePadding
        config.buttonSize = .large
        config.cornerStyle = .fixed
        config.background.cornerRadius = filledButtonCornerRadius
        config.baseBackgroundColor = .primary
        config.baseForegroundColor = .white
        heightAnchor.constraint(equalToConstant: filledButtonHeight).isActive = true
        self.configuration = config
    }

    override func updateConfiguration() {
        guard var config = configuration else { return }
        switch state {
        case .highlighted:
            config.baseBackgroundColor = UIColor.systemBlue.withAlphaComponent(nearSolidOpacity)
            config.baseForegroundColor = .white
        case .disabled:
            config.baseBackgroundColor = .systemGray4
            config.baseForegroundColor = .systemGray
        default:
            config.baseBackgroundColor = .primary
            config.baseForegroundColor = .white
        }

        self.configuration = config
    }
}
