import UIKit

class DashedButton: UIButton {
    private let dashedBorderLayer = CAShapeLayer()
    var config = UIButton.Configuration.plain()
    
    init() {
        super.init(frame: .zero)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    func configure(title: String = "", systemImageName: String = "") {
        
    }
    
    func setup() {
        setupBorder()

        config.title = "Add Medicine"
        config.baseForegroundColor = .systemBlue

        let symbolConfig = UIImage.SymbolConfiguration(
            pointSize: 16,
            weight: .regular
        )

        config.image = UIImage(
            systemName: "plus",
            withConfiguration: symbolConfig
        )

        config.imagePlacement = .leading
        config.imagePadding = 8

        config.contentInsets = NSDirectionalEdgeInsets(
            top: 12,
            leading: 20,
            bottom: 12,
            trailing: 20
        )
        
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = UIFont.PlusJakartaSansRegular(size: 16)
            return outgoing
        }
        self.dashColor = .systemBlue
        self.dashPattern = [4, 2]
        self.cornerRadius = 12
        self.configuration = config
    }

    var dashColor: UIColor = .systemBlue {
        didSet { dashedBorderLayer.strokeColor = dashColor.cgColor }
    }
    var dashWidth: CGFloat = 0.8 {
        didSet {
            dashedBorderLayer.lineWidth = dashWidth
            setNeedsLayout()
        }
    }
    var dashPattern: [NSNumber] = [1, 1] {
        didSet { dashedBorderLayer.lineDashPattern = dashPattern }
    }

    var cornerRadius: CGFloat = 8 {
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
}
