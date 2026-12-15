import UIKit

final class StatusBadgeView: UILabel {

    enum Style {
        case success
        case warning
        case danger
        case info
        case neutral

        var colors: (background: UIColor, text: UIColor) {
            switch self {
            case .success:
                return (UIColor.systemGreen.withAlphaComponent(Constants.Opacity.op20), .systemGreen)
            case .warning:
                return (UIColor.systemOrange.withAlphaComponent(Constants.Opacity.op30 / 2), .systemOrange)
            case .danger:
                return (UIColor.systemRed.withAlphaComponent(Constants.Opacity.op30 / 2), .systemRed)
            case .info:
                return (UIColor.systemBlue.withAlphaComponent(Constants.Opacity.op30 / 2), .systemBlue)
            case .neutral:
                return (UIColor.systemGray.withAlphaComponent(Constants.Opacity.op30 / 2), .secondaryLabel)
            }
        }
    }

    var contentInsets = UIEdgeInsets(top: Constants.Padding.pd3, left: Constants.Padding.pd8, bottom: Constants.Padding.pd3, right: Constants.Padding.pd8) {
        didSet { invalidateIntrinsicContentSize() }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft12)
        adjustsFontForContentSizeCategory = true
        textAlignment = .center
        clipsToBounds = true
        setContentHuggingPriority(.required, for: .horizontal)
        setContentCompressionResistancePriority(.required, for: .horizontal)
    }

    func configure(text: String, style: Style) {
        self.text = text
        let palette = style.colors
        backgroundColor = palette.background
        textColor = palette.text
    }

    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: contentInsets))
    }

    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(
            width: size.width + contentInsets.left + contentInsets.right,
            height: size.height + contentInsets.top + contentInsets.bottom
        )
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }
}
