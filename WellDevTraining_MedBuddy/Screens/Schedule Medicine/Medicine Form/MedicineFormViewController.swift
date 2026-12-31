import UIKit

class MedicineFormViewController: UIViewController {
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    private let formHeading = UILabel()
    private let brandNameField = TextFieldView()
    private let genericNameField = TextFieldView()
    private let dosageTypeField = TextFieldView()
    private let strengthField = TextFieldView()
    private let manufacturerField = TextFieldView()
    private let nextButton = FilledButton()
    var onTapNext: ((MedicineSummary) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupNavigation()
        setupFields()
        buildForm()
        setupActions()
    }


    private func setupView() {
        view.addSubview(scrollView)
        view.addSubview(nextButton)
        view.backgroundColor = .secondarySystemBackground

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        contentStack.axis = .vertical
        contentStack.spacing = Constants.Padding.pd20

        scrollView.addSubview(contentStack)
        
        nextButton.configure(style: .primary, title: String(localized: "Next"), systemImageName: "arrow.right")
        nextButton.imagePlacement = .trailing
        nextButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            scrollView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            scrollView.bottomAnchor.constraint(
                equalTo: nextButton.topAnchor,
                constant: -Constants.Padding.pd12
            ),

            contentStack.topAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.topAnchor,
                constant: Constants.Padding.pd20
            ),
            contentStack.leadingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            contentStack.trailingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            contentStack.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd24
            ),
            contentStack.widthAnchor.constraint(
                equalTo: scrollView.frameLayoutGuide.widthAnchor,
                constant: -Constants.Height.ht40
            ),

            nextButton.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            nextButton.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            nextButton.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd12
            ),
            nextButton.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht44
            ),
        ])
    }

    private func setupNavigation() {
        title = String(localized: "Schedule Medicine")
        navigationItem.largeTitleDisplayMode = .never
    }

    private func setupFields() {
        brandNameField.configure(label: "Brand Name *", placeholder: "e.g. Napa, Sergel")
        genericNameField.configure(label: "Generic Name", placeholder: "e.g. Paracetamol")
        dosageTypeField.configure(label: "Dosage Form", placeholder: "e.g. Tablet, Capsule")
        strengthField.configure(label: "Strength", placeholder: "e.g. 500 mg")
        manufacturerField.configure(label: "Manufacturer", placeholder: "e.g. Renata Limited")
    }
    
    private func buildForm()  {
        let titleLabel = UILabel()
        titleLabel.text = String(localized: "Medicine Information")
        titleLabel.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft18)
        let stack = UIStackView(arrangedSubviews: [titleLabel, brandNameField, genericNameField, dosageTypeField, strengthField, manufacturerField])
        stack.axis = .vertical
        stack.spacing = Constants.Padding.pd12
        stack.setCustomSpacing(Constants.Padding.pd20, after: titleLabel)
        contentStack.addArrangedSubview(stack)
    }

    private func setupActions() {
        nextButton.addTarget(
            self,
            action: #selector(saveMedicine),
            for: .touchUpInside
        )
    }

    @objc private func saveMedicine() {
        let brandName = trimmedValue(brandNameField.textField)
        guard !brandName.isEmpty else {
            showError(String(localized: "Brand name is required."))
            return
        }
        let medicine = MedicineSummary(
            brandName: brandName,
            genericName: optionalValue(genericNameField.textField),
            dosageForm: optionalValue(dosageTypeField.textField),
            strength: optionalValue(strengthField.textField),
            manufacturer: optionalValue(manufacturerField.textField)
        )
        onTapNext?(medicine)
    }

    private func trimmedValue(_ field: UITextField) -> String {
        field.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    private func optionalValue(_ field: UITextField) -> String {
        let value = trimmedValue(field)
        return value.isEmpty ? "" : value
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: String(localized: "Missing Information"),
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: String(localized: "OK"), style: .default))
        present(alert, animated: true)
    }
}
