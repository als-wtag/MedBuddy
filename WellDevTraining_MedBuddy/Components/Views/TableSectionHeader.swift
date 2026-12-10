import UIKit

class TableSectionHeader: UITableViewHeaderFooterView {
    
    static let reuseIdentifier = "TableSectionHeader"
    private let iconImage = UIImageView()
    private let titleLabel = UILabel()
    private var iconAspectRatioConstraint: NSLayoutConstraint?
 
    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        setupViews()
    }

    required init?(coder: NSCoder) { fatalError() }
    
    private func setupIconImage() {
        iconImage.translatesAutoresizingMaskIntoConstraints = false
        iconImage.contentMode = .scaleAspectFit
        NSLayoutConstraint.activate([
            iconImage.heightAnchor.constraint(equalToConstant: Constants.ImageSize.im22)
        ])
    }
    
    private func setupViews() {
        setupIconImage()
        titleLabel.font = UIFont.PlusJakartaSansLight(size: Constants.FontSize.ft15)
        let stack = UIStackView(arrangedSubviews: [iconImage, titleLabel])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.spacing = Constants.Padding.pd8
        stack.alignment = .center
        contentView.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: contentView.topAnchor),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }
    
    func configure(title: String, image: UIImage?) {
        titleLabel.text = title
        iconImage.image = image
        iconAspectRatioConstraint?.isActive = false
        if let image = image, image.size.height > 0 {
            let aspectRatio = image.size.width / image.size.height
            let constraint = iconImage.widthAnchor.constraint(equalTo: iconImage.heightAnchor, multiplier: aspectRatio)
            constraint.isActive = true
            iconAspectRatioConstraint = constraint
        }
    }
}
