import UIKit

final class LinkButton: UIButton {

    init(title: String, systemImageName: String? = nil) {
        super.init(frame: .zero)
        setupConfiguration(title: title, systemImageName: systemImageName)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupConfiguration(title: title(for: .normal) ?? "", systemImageName: nil)
    }

    private func setupConfiguration(title: String, systemImageName: String?) {
        var config = UIButton.Configuration.plain()
        var attributedTitle = AttributedString(title)
        attributedTitle.font = UIFont.PlusJakartaSansSemiBold(size: 15)
        config.attributedTitle = attributedTitle
        config.image = UIImage(systemName: "arrow.up.forward")
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(
            pointSize: 15,
            weight: .regular,
            scale: .default
        )
        config.imagePlacement = .trailing
        config.imagePadding = 4
        config.baseForegroundColor = UIColor(hex: "#1c61fd")
        config.contentInsets = .zero
        self.configuration = config
        self.contentHorizontalAlignment = .center
    }

    override func updateConfiguration() {
        guard var config = configuration else { return }
        switch state {
        case .highlighted:
            config.baseBackgroundColor = .white
            config.baseForegroundColor = UIColor(hex: "#1c61fdcc")
        case .disabled:
            config.baseBackgroundColor = .systemGray4
            config.baseForegroundColor = .systemGray
        default:
            config.baseBackgroundColor = .white
            config.baseForegroundColor = UIColor(hex: "#1c61fd")
        }

        self.configuration = config
    }
    
    func configure(image: UIImage?) {
        self.configuration?.image = image
    }
}
