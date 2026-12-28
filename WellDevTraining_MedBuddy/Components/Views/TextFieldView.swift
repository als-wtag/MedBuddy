import UIKit

class TextFieldView: UIView, UITextFieldDelegate {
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
        fieldLabel.textColor = .medbuddyPrimaryLabel
        fieldLabel.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft16)
        NSLayoutConstraint.activate([
            fieldLabel.topAnchor.constraint(equalTo: topAnchor),
            fieldLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            fieldLabel.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
    
    private func setupTextField() {
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Diabetes medicines"
        textField.delegate = self
        NSLayoutConstraint.activate([
            textField.topAnchor.constraint(equalTo: fieldLabel.bottomAnchor, constant: Constants.Padding.pd6),
            textField.leadingAnchor.constraint(equalTo: leadingAnchor),
            textField.trailingAnchor.constraint(equalTo: trailingAnchor),
            textField.heightAnchor.constraint(equalToConstant: Constants.Height.ht40),
            textField.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
    }
    
    func configure(label: String = "", placeholder: String = "") {
        fieldLabel.text = label
        textField.placeholder = placeholder
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
