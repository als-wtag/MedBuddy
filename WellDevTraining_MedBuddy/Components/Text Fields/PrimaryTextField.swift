import UIKit

class PrimaryTextField: UITextField {
    private var padding = UIEdgeInsets(top: Constants.Padding.pd0, left: Constants.Padding.pd12, bottom: Constants.Padding.pd0, right: Constants.Padding.pd12)
    
    init() {
        super.init(frame: .zero)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        self.borderStyle = .none
        self.layer.masksToBounds = false
        self.backgroundColor = .systemBackground
        self.layer.cornerRadius = Constants.Radius.rd8
        self.layer.borderWidth = Constants.StrokeWidth.st1
        self.layer.borderColor = UIColor.systemGray4.cgColor
    }

    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }

    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }

    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
}
