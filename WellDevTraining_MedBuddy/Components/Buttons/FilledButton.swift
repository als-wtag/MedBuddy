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
            config.baseBackgroundColor = .accent
            config.baseForegroundColor = .white
        case .secondary:
//            config.background.strokeColor = .accent
//            config.background.strokeWidth = Constants.StrokeWidth.st1
            config.baseBackgroundColor = .medbuddySecondaryButtonBackground
            config.baseForegroundColor = .label
        }
        heightAnchor.constraint(equalToConstant: Constants.Height.ht44)
            .isActive = true
        self.configuration = config
    }

    override func updateConfiguration() {
        guard var config = configuration else { return }
        switch state {
        case .highlighted:
            config.baseBackgroundColor = style == .primary ? .medbuddyTabSelected : .medbuddySecondaryButtonBackgroundHighlighted
        case .disabled:
            config.baseBackgroundColor = .systemGray4
            config.baseForegroundColor = .systemGray
        default:
            config.baseBackgroundColor = style == .primary ? .accent : .medbuddySecondaryButtonBackground
            config.baseForegroundColor = style == .primary ? .white : .label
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
