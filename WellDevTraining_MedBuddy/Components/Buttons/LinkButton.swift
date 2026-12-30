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
            pointSize: Constants.ImageSize.im16,
            weight: .regular,
            scale: .default
        )
        config.imagePlacement = .trailing
        config.imagePadding = Constants.Padding.pd4
        config.baseForegroundColor = .primary
        config.contentInsets = .zero
        self.configuration = config
        self.contentHorizontalAlignment = .center
    }

    override func updateConfiguration() {
        guard var config = configuration else { return }
        switch state {
        case .highlighted:
            config.baseBackgroundColor = UIColor.systemBlue.withAlphaComponent(Constants.Opacity.op80)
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
