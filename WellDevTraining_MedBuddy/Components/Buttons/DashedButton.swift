import UIKit

class DashedButton: UIButton {
    private let dashedBorderLayer = CAShapeLayer()
    private var config = UIButton.Configuration.plain()
    
    init() {
        super.init(frame: .zero)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("Error: init(coder:) not initialzed")
    }

    func setupView() {
        setupBorder()
        config.title = "Add Medicine"
        config.baseForegroundColor = .medbuddyPrimaryLabel
        let symbolConfig = UIImage.SymbolConfiguration(
            pointSize: Constants.ImageSize.im16,
            weight: .regular
        )
        config.image = UIImage(
            systemName: "plus",
            withConfiguration: symbolConfig
        )
        config.imagePlacement = .leading
        config.imagePadding = Constants.Padding.pd8
        config.contentInsets = NSDirectionalEdgeInsets(
            top: Constants.Padding.pd12,
            leading: Constants.Padding.pd20,
            bottom: Constants.Padding.pd12,
            trailing: Constants.Padding.pd20
        )
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = UIFont.PlusJakartaSansRegular(size: Constants.ImageSize.im16)
            return outgoing
        }
        self.dashColor = .medbuddyPrimaryLabel
        self.dashPattern = [Constants.Length.lt4, Constants.Length.lt2].map{ NSNumber(value: $0) }
        self.cornerRadius = Constants.Radius.rd12
        self.configuration = config
    }

    var dashColor: UIColor = .systemBlue {
        didSet { dashedBorderLayer.strokeColor = dashColor.cgColor }
    }
    var dashWidth: CGFloat = Constants.StrokeWidth.st08 {
        didSet {
            dashedBorderLayer.lineWidth = dashWidth
            setNeedsLayout()
        }
    }
    var dashPattern: [NSNumber] = [Constants.Length.lt1, Constants.Length.lt1].map{ NSNumber(value: $0) } {
        didSet { dashedBorderLayer.lineDashPattern = dashPattern }
    }

    var cornerRadius: CGFloat = Constants.Radius.rd8 {
        didSet { setNeedsLayout() }
    }

    private func setupBorder() {
        dashedBorderLayer.fillColor = UIColor.clear.cgColor
        dashedBorderLayer.strokeColor = dashColor.cgColor
        dashedBorderLayer.lineWidth = dashWidth
        dashedBorderLayer.lineDashPattern = dashPattern
        layer.addSublayer(dashedBorderLayer)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let inset = dashWidth / 2
        let pathRect = bounds.insetBy(dx: inset, dy: inset)
        dashedBorderLayer.frame = bounds
        dashedBorderLayer.path =
            UIBezierPath(
                roundedRect: pathRect,
                cornerRadius: max(0, cornerRadius - inset)
            ).cgPath
    }
    
    func configure(title: String = "", systemImageName: String = "") {
        config.title = title
        config.image = UIImage(systemName: systemImageName)
        self.configuration = config
    }
}
