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
                return (UIColor.systemGreen.withAlphaComponent(0.2), .systemGreen)
            case .warning:
                return (UIColor.systemOrange.withAlphaComponent(0.15), .systemOrange)
            case .danger:
                return (UIColor.systemRed.withAlphaComponent(0.15), .systemRed)
            case .info:
                return (UIColor.systemBlue.withAlphaComponent(0.15), .systemBlue)
            case .neutral:
                return (UIColor.systemGray.withAlphaComponent(0.15), .secondaryLabel)
            }
        }
    }

    var contentInsets = UIEdgeInsets(top: 3, left: 8, bottom: 3, right: 8) {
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
        font = UIFont.PlusJakartaSansSemiBold(size: 12)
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
