import UIKit

final class LinkButton: UIButton {

    init(title: String? = nil, systemImageName: String? = nil) {
        super.init(frame: .zero)
        setupConfiguration(title: title, systemImageName: systemImageName)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    private func setupConfiguration(title: String?, systemImageName: String?) {
        var config = UIButton.Configuration.plain()
        var attributedTitle = AttributedString(title ?? "")
        attributedTitle.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft15)
        config.attributedTitle = attributedTitle
        config.image = UIImage(systemName: "arrow.up.forward")
        config.preferredSymbolConfigurationForImage = UIImage.SymbolConfiguration(
            pointSize: Constants.ImageSize.im15,
            weight: .regular,
            scale: .default
        )
        config.imagePlacement = .trailing
        config.imagePadding = Constants.Padding.pd4
        config.baseForegroundColor = .medbuddyLinkText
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
            config.baseBackgroundColor = .clear
            config.baseForegroundColor = .medbuddyLinkText
        }
        self.configuration = config
    }
    
    func configure(title: String?, systemImageName: String?) {
        var attributedTitle = AttributedString(title ?? "")
        attributedTitle.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft15)
        self.configuration?.attributedTitle = attributedTitle
        self.configuration?.image = UIImage(systemName: systemImageName ?? "")
    }
}
