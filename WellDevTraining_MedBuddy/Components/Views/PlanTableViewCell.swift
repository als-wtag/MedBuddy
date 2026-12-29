import UIKit

class PlanTableViewCell: UITableViewCell {
    static let identifier = "MedicineTableViewCell"
    private var planRowView: PlanRowView?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = .clear
        accessoryType = .disclosureIndicator
        let selectionView = UIView()
        selectionView.backgroundColor = .medbuddyTableCellSelected
        selectionView.layer.cornerRadius = Constants.Radius.rd12
        self.selectedBackgroundView = selectionView
    }

    func configure(
        title: String,
        medicinesCount: Int,
        isActive: Bool,
        imageText: String = "capsuleJar"
    ) {
        planRowView?.removeFromSuperview()
        let planRowView = PlanRowView()
        planRowView.configure(
            title: title,
            subTitle: "\(medicinesCount) medicine\(medicinesCount != 1 ? "s" : "")",
            isActive: isActive,
            imageText: imageText
        )
        contentView.addSubview(planRowView)
        planRowView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            planRowView.topAnchor.constraint(equalTo: contentView.topAnchor),
            planRowView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            planRowView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            planRowView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        self.planRowView = planRowView
    }
}
