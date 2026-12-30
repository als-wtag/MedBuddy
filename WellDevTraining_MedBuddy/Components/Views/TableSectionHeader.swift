import UIKit

class TableSectionHeader: UITableViewHeaderFooterView {
    
    static let reuseIdentifier = "TableSectionHeader"
    private let sectionIconImage = UIImageView()
    private let sectionTitleLabel = UILabel()
    private var iconAspectRatioConstraint: NSLayoutConstraint?
 
    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        setupViews()
        setupIconImage()
    }

    required init?(coder: NSCoder) { fatalError() }
    
    private func setupIconImage() {
        sectionIconImage.translatesAutoresizingMaskIntoConstraints = false
        sectionIconImage.contentMode = .scaleAspectFit
        NSLayoutConstraint.activate([
            sectionIconImage.heightAnchor.constraint(equalToConstant: Constants.ImageSize.im22)
        ])
    }
    
    private func setupViews() {
        sectionTitleLabel.font = UIFont.PlusJakartaSansLight(size: Constants.FontSize.ft15)
        let contentWrapperStack = UIStackView(arrangedSubviews: [sectionIconImage, sectionTitleLabel])
        contentWrapperStack.translatesAutoresizingMaskIntoConstraints = false
        contentWrapperStack.spacing = Constants.Padding.pd8
        contentWrapperStack.alignment = .center
        contentView.addSubview(contentWrapperStack)
        NSLayoutConstraint.activate([
            contentWrapperStack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            contentWrapperStack.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            contentWrapperStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            contentWrapperStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }
    
    func configure(title: String, image: UIImage?) {
        sectionTitleLabel.text = title
        sectionIconImage.image = image?.withTintColor(.medbuddyTableSectionHeaderIcon, renderingMode: .alwaysOriginal)
        iconAspectRatioConstraint?.isActive = false
        if let image = image, image.size.height > 0 {
            let aspectRatio = image.size.width / image.size.height
            let constraint = sectionIconImage.widthAnchor.constraint(equalTo: sectionIconImage.heightAnchor, multiplier: aspectRatio)
            constraint.isActive = true
            iconAspectRatioConstraint = constraint
        }
    }
}
