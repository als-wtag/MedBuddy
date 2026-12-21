import UIKit

final class FilledButton: UIButton {
    let style: ButtonStyle
    var imagePlacement: NSDirectionalRectEdge = .leading {
        didSet { self.configuration?.imagePlacement = imagePlacement }
    }
    
    init(style: ButtonStyle = .primary) {
        self.style = style
        super.init(frame: .zero)
        setupConfiguration()
    }

    required init?(coder: NSCoder) {
        fatalError("Not initialized")
    }

    private func setupConfiguration() {
        var config = UIButton.Configuration.filled()
        config.preferredSymbolConfigurationForImage =
            UIImage.SymbolConfiguration(
                pointSize: Constants.ImageSize.im16,
                weight: .regular,
                scale: .default
            )
        config.imagePlacement = .leading
        config.imagePadding = Constants.Padding.pd6
        config.buttonSize = .large
        config.cornerStyle = .fixed
        config.background.cornerRadius = Constants.Radius.rd10
        switch style {
        case .primary:
            config.baseBackgroundColor = .primary
            config.baseForegroundColor = .white
        case .secondary:
            config.background.strokeColor = .primary
            config.background.strokeWidth = Constants.StrokeWidth.st1
            config.baseBackgroundColor = .systemBackground
            config.baseForegroundColor = .primary
        }
        heightAnchor.constraint(equalToConstant: Constants.Height.ht44)
            .isActive = true
        self.configuration = config
    }

    override func updateConfiguration() {
        guard var config = configuration else { return }
        switch state {
        case .highlighted:
            config.baseBackgroundColor = UIColor.systemBlue.withAlphaComponent(
                Constants.Opacity.op80
            )
            config.baseForegroundColor = .white
        case .disabled:
            config.baseBackgroundColor = .systemGray4
            config.baseForegroundColor = .systemGray
        default:
            config.baseBackgroundColor = style == .primary ? .primary : .systemBackground
            config.baseForegroundColor = style == .primary ? .white : .primary
        }

        self.configuration = config
    }
    
    func configure(style: ButtonStyle? = .primary, title: String?, systemImageName: String?) {
        var attributedTitle = AttributedString(title ?? "")
        attributedTitle.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft14)
        self.configuration?.attributedTitle = attributedTitle
        self.configuration?.image = UIImage(systemName: systemImageName ?? "")
    }
}
