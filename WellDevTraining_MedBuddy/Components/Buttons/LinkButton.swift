import UIKit

final class LinkButton: UIButton {

    init(title: String, systemImageName: String? = nil) {
        super.init(frame: .zero)
        setupConfiguration(title: title, systemImageName: systemImageName)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    private func setupConfiguration(title: String, systemImageName: String?) {
        var config = UIButton.Configuration.plain()
        config.title = title
        config.image = UIImage(systemName: "chevron.forward")
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(
            pointSize: linkButtonImageSize,
            weight: .regular,
            scale: .default
        )
        config.imagePlacement = .trailing
        config.imagePadding = linkButtonImagePadding
        config.baseForegroundColor = .primary
        config.contentInsets = .zero
        self.configuration = config
        self.contentHorizontalAlignment = .center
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
            config.baseBackgroundColor = .white
            config.baseForegroundColor = .primary
        }

        self.configuration = config
    }
}
