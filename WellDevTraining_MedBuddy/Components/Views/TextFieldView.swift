import UIKit

class TextFieldView: UIView {
    let fieldLabel = UILabel()
    let textField = PrimaryTextField()
    
    init() {
        super.init(frame: .zero)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        addSubview(fieldLabel)
        addSubview(textField)
        setupFieldLabel()
        setupTextField()
    }
    
    private func setupFieldLabel() {
        fieldLabel.translatesAutoresizingMaskIntoConstraints = false
        fieldLabel.text = "Plan Name"
        fieldLabel.textColor = .black
        fieldLabel.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft16)
        NSLayoutConstraint.activate([
            fieldLabel.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            fieldLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 0),
            fieldLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 0)
        ])
    }
    
    private func setupTextField() {
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Diabetes medicines"
        NSLayoutConstraint.activate([
            textField.topAnchor.constraint(equalTo: fieldLabel.bottomAnchor, constant: Constants.Padding.pd6),
            textField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 0),
            textField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 0),
            textField.heightAnchor.constraint(equalToConstant: Constants.Height.ht40),
        ])
    }
    
    func configure(label: String = "", placeholder: String = "") {
        fieldLabel.text = label
        textField.placeholder = placeholder
    }
}
