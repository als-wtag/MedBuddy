import UIKit

class MedicineDetailView: UIView {
    private let headingIcon = UIImageView()
    private let headingText = UILabel()
    private let descriptionText = UILabel()
    
    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupHeadingIcon()
        setupHeadingText()
        setupDescriptionText()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func addSubviews() {
        addSubview(headingIcon)
        addSubview(headingText)
        addSubview(descriptionText)
    }
    
    private func setupHeadingIcon() {
        headingIcon.image = UIImage(systemName: "info.circle.fill")
        headingIcon.tintColor = .primary
        headingIcon.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            headingIcon.topAnchor.constraint(equalTo: topAnchor),
            headingIcon.leadingAnchor.constraint(equalTo: leadingAnchor),
            headingIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht24),
            headingIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht24),
        ])
    }
    
    private func setupHeadingText() {
        headingText.text = "About this medicine"
        headingText.font = UIFont.PlusJakartaSansSemiBold(size: Constants.FontSize.ft18)
        headingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            headingText.centerYAnchor.constraint(equalTo: headingIcon.centerYAnchor),
            headingText.leadingAnchor.constraint(equalTo: headingIcon.trailingAnchor, constant: Constants.Padding.pd8),
            headingText.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
    
    private func setupDescriptionText() {
        let markdownString = "Tap **Save** to keep *all* changes, or visit [Apple](https://apple.com)."
        let attributedString = try! AttributedString(markdown: markdownString)
        let nsAttributedString = NSAttributedString(attributedString)
        descriptionText.attributedText = nsAttributedString
        descriptionText.font = UIFont.PlusJakartaSansRegular(size: Constants.FontSize.ft14)
        descriptionText.numberOfLines = 0
        descriptionText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            descriptionText.topAnchor.constraint(equalTo: headingIcon.bottomAnchor, constant: Constants.Padding.pd6),
            descriptionText.leadingAnchor.constraint(equalTo: leadingAnchor),
            descriptionText.trailingAnchor.constraint(equalTo: trailingAnchor),
            descriptionText.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.Padding.pd6),
        ])
    }
    
    func configure(headingText: String, descriptionText: String) {
        self.headingText.text = headingText
        
        let options = AttributedString.MarkdownParsingOptions(
            interpretedSyntax: .inlineOnlyPreservingWhitespace
        )
        if let attributedString = try? AttributedString(markdown: descriptionText, options: options) {
            self.descriptionText.attributedText = NSAttributedString(attributedString)
        }
    }
}
