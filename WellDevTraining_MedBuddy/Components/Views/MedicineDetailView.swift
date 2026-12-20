import UIKit

class MedicineDetailView: UIView {
    let medicineDetailHeadingIcon = UIImageView()
    let medicineDetailHeadingText = UILabel()
    let medicineDetailDescriptionText = UILabel()
    
    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupMedicineDetailHeadingIcon()
        setupMedicineDetailHeadingText()
        setupMedicineDetailDescriptionText()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func addSubviews() {
        addSubview(medicineDetailHeadingIcon)
        addSubview(medicineDetailHeadingText)
        addSubview(medicineDetailDescriptionText)
    }
    
    private func setupMedicineDetailHeadingIcon() {
        medicineDetailHeadingIcon.image = UIImage(systemName: "info.circle.fill")
        medicineDetailHeadingIcon.tintColor = .primary
        medicineDetailHeadingIcon.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineDetailHeadingIcon.topAnchor.constraint(equalTo: topAnchor),
            medicineDetailHeadingIcon.leadingAnchor.constraint(equalTo: leadingAnchor),
            medicineDetailHeadingIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht24),
            medicineDetailHeadingIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht24),
        ])
    }
    
    private func setupMedicineDetailHeadingText() {
        medicineDetailHeadingText.text = "About this medicine"
        medicineDetailHeadingText.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft18)
        medicineDetailHeadingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineDetailHeadingText.centerYAnchor.constraint(equalTo: medicineDetailHeadingIcon.centerYAnchor),
            medicineDetailHeadingText.leadingAnchor.constraint(equalTo: medicineDetailHeadingIcon.trailingAnchor, constant: Constants.Padding.pd8),
            medicineDetailHeadingText.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
    
    private func setupMedicineDetailDescriptionText() {
        let markdownString = "Tap **Save** to keep *all* changes, or visit [Apple](https://apple.com)."
        let attributedString = try! AttributedString(markdown: markdownString)
        let nsAttributedString = NSAttributedString(attributedString)
        medicineDetailDescriptionText.attributedText = nsAttributedString
        medicineDetailDescriptionText.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft14)
        medicineDetailDescriptionText.numberOfLines = 0
        medicineDetailDescriptionText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineDetailDescriptionText.topAnchor.constraint(equalTo: medicineDetailHeadingIcon.bottomAnchor, constant: Constants.Padding.pd6),
            medicineDetailDescriptionText.leadingAnchor.constraint(equalTo: leadingAnchor),
            medicineDetailDescriptionText.trailingAnchor.constraint(equalTo: trailingAnchor),
            medicineDetailDescriptionText.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.Padding.pd6),
        ])
    }
    
    func configure(headingText: String, descriptionText: String) {
        self.medicineDetailHeadingText.text = headingText
        
        let options = AttributedString.MarkdownParsingOptions(
            interpretedSyntax: .inlineOnlyPreservingWhitespace
        )
        if let attributedString = try? AttributedString(markdown: descriptionText, options: options) {
            self.medicineDetailDescriptionText.attributedText = NSAttributedString(attributedString)
        }
    }
}
