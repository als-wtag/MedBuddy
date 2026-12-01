import UIKit

final class SecondaryButton: UIButton {

    init(title: String, systemImageName: String? = nil) {
        super.init(frame: .zero)
        setupConfiguration(title: title, systemImageName: systemImageName)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupConfiguration(title: title(for: .normal) ?? "", systemImageName: nil)
    }

    private func setupConfiguration(title: String, systemImageName: String?) {
        var config = UIButton.Configuration.filled()
        var attributedTitle = AttributedString(title)
        attributedTitle.font = UIFont.PlusJakartaSansSemiBold(size: 14)
        config.attributedTitle = attributedTitle
        config.image = UIImage(systemName: systemImageName ?? "")
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(
            pointSize: 14,
            weight: .regular,
            scale: .default
        )
        config.imagePlacement = .leading
        config.imagePadding = 8
        config.buttonSize = .large
        config.cornerStyle = .fixed
        config.background.cornerRadius = 10
        config.background.strokeColor = UIColor(hex: "#1c61fd")
        config.background.strokeWidth = 1
        config.baseBackgroundColor = UIColor(hex: "#ffffff")
        config.baseForegroundColor = UIColor(hex: "#1c61fd")
        heightAnchor.constraint(equalToConstant: 44).isActive = true
        self.configuration = config
    }

    override func updateConfiguration() {
        guard var config = configuration else { return }
        switch state {
        case .highlighted:
            config.background.strokeColor = UIColor(hex: "#1c61fdcc")
            config.baseBackgroundColor = UIColor(hex: "#1c61fdcc")
            config.baseForegroundColor = .white
        case .disabled:
            config.background.strokeColor = .systemGray3
            config.baseBackgroundColor = .systemGray4
            config.baseForegroundColor = .systemGray
        default:
            config.background.strokeColor = UIColor(hex: "#1c61fd")
            config.baseBackgroundColor = UIColor(hex: "#ffffff")
            config.baseForegroundColor = UIColor(hex: "#1c61fd")
        }

        self.configuration = config
    }
}
