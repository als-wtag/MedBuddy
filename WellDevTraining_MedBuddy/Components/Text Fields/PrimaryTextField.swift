import UIKit

class PrimaryTextField: UITextField {
    private var padding = UIEdgeInsets(top: Constants.Padding.pd0, left: Constants.Padding.pd12, bottom: Constants.Padding.pd0, right: Constants.Padding.pd12)
    
    init() {
        super.init(frame: .zero)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    private func setupView() {
        self.textColor = .medbuddyPrimaryLabel
        self.borderStyle = .none
        self.layer.masksToBounds = false
        self.backgroundColor = .medbuddySecondaryCardBackground
        self.layer.cornerRadius = Constants.Radius.rd8
        self.layer.borderWidth = Constants.StrokeWidth.st1
        self.layer.borderColor = UIColor.medbuddyPrimaryCardBorder.cgColor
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
