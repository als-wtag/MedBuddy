import UIKit

class AppBackgroundView: UIView {
    private var isDark: Bool { traitCollection.userInterfaceStyle == .dark }
    var darkGlowStrength: CGFloat  = 0.50 { didSet { applyColors() } }
    var lightGlowStrength: CGFloat = 0.16 { didSet { applyColors() } }
    private let glowColor = UIColor.accent
    private let glow = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupBackground()
    }

    required init?(coder: NSCoder) {
        fatalError("error: init(coder:) not implemented")
    }

    private func setupBackground() {
        isUserInteractionEnabled = false
        isAccessibilityElement = false
        glow.type = .radial
        glow.startPoint = CGPoint(x: 0.5, y: 0.5)
        glow.endPoint = CGPoint(x: 1, y: 1)
        glow.locations = [0, 0.3, 0.6, 0.85, 1]
        layer.addSublayer(glow)
        applyColors()
        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: Self, previousTraitCollection: UITraitCollection) in
            self.applyColors()
        }
    }

    private func applyColors() {
        backgroundColor = UIColor.medbuddyPrimaryBackground
        let peak = isDark ? darkGlowStrength : lightGlowStrength
        glow.colors = [1.0, 0.6, 0.22, 0.05, 0.0].map {
            glowColor.withAlphaComponent(peak * $0).cgColor
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let width = bounds.width
        let centerX = width * 0.26
        let radiusX = width * 0.80
        let radiusY = width * 0.70
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        glow.frame = CGRect(x: centerX - radiusX, y: -radiusY, width: radiusX * 2, height: radiusY * 2)
        CATransaction.commit()
    }
    
    static func setupBackground(for view: UIView) {
        let background = AppBackgroundView()
        background.translatesAutoresizingMaskIntoConstraints = false
        view.insertSubview(background, at: 0)
        NSLayoutConstraint.activate([
            background.topAnchor.constraint(equalTo: view.topAnchor),
            background.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            background.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            background.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        view.backgroundColor = .clear
    }
}
