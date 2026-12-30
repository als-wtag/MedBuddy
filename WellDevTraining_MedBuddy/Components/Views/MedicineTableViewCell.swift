import UIKit

class MedicineTableViewCell: UITableViewCell {
    static let identifier = "MedicineTableViewCell"
    private var medicineRowView: MedicineRowView?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        accessoryType = .disclosureIndicator
        setupSelectionColor()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupSelectionColor() {
        let selectionView = UIView()
        selectionView.backgroundColor = .systemGray5
        selectionView.layer.cornerRadius = Constants.Radius.rd12
        self.selectedBackgroundView = selectionView
    }

    func configure(
        contentType: ContentType = .medicineItem,
        reminderItem: ReminderItem? = nil,
        brandName: String,
        genericName: String?,
        strength: String?,
        scheduleInfo: String?,
        imageText: String = "tablet",
        status: MedicationLogStatus = .pending
    ) {
        medicineRowView?.removeFromSuperview()
        let medicineRowView = MedicineRowView(
            contentType: contentType,
            reminderItem: reminderItem
        )
        medicineRowView.configure(
            brandName: brandName,
            genericName: genericName,
            strength: strength,
            scheduleInfo: scheduleInfo,
            imageText: imageText,
            status: status
        )
        contentView.addSubview(medicineRowView)
        medicineRowView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            medicineRowView.topAnchor.constraint(equalTo: contentView.topAnchor),
            medicineRowView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            medicineRowView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            medicineRowView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        self.medicineRowView = medicineRowView
    }
}
