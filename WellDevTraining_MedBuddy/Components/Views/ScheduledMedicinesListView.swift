import UIKit

class ScheduledMedicinesListView: UIView {
    var reminderItems: [ReminderItem] = []
    
    let headingWraper = UIView()
    private let headingLabel = UILabel()
    let seeAllButton = LinkButton(title: "See all", systemImageName: "star")
    private var addMedicineButton = DashedButton()
    private let medicinesTable = UITableView()
    private var tableHeightConstraint: NSLayoutConstraint!
    private var containerHeightConstraint: NSLayoutConstraint!
    private let maxTableHeight: CGFloat = Constants.Height.ht80 * 3
    private let headingHeight: CGFloat = Constants.Height.ht30
    private let buttonHeight: CGFloat = Constants.Height.ht54

    var onHeightChange: (() -> Void)?
    var onTapAddMedicine: (() -> Void)?

    init() {
        super.init(frame: .zero)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) not implemented")
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        addSubviews()
        setupHeading()
        setupAddMedicineButton()
        setupMedicineTable()
        containerHeightConstraint = heightAnchor.constraint(
            equalToConstant: headingHeight + buttonHeight
                + Constants.Padding.pd12
        )
        containerHeightConstraint.isActive = true
    }
    
    private func addSubviews() {
        addSubview(headingWraper)
        addSubview(addMedicineButton)
        addSubview(medicinesTable)
    }
    
    private func setupHeading() {
        headingWraper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            headingWraper.leadingAnchor.constraint(equalTo: leadingAnchor),
            headingWraper.trailingAnchor.constraint(equalTo: trailingAnchor),
            headingWraper.topAnchor.constraint(equalTo: topAnchor),
            headingWraper.heightAnchor.constraint(
                equalToConstant: headingHeight
            ),
        ])
        headingLabel.translatesAutoresizingMaskIntoConstraints = false
        headingWraper.addSubview(headingLabel)
        headingWraper.addSubview(seeAllButton)
        setupHeadingLabel()
        setupSeeAllButton()
    }
    
    private func setupHeadingLabel() {
        headingLabel.text = "Medicines"
        headingLabel.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft16)
        NSLayoutConstraint.activate([
            headingLabel.leadingAnchor.constraint(
                equalTo: headingWraper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            headingLabel.topAnchor.constraint(
                equalTo: headingWraper.topAnchor,
                constant: Constants.Padding.pd12
            ),
        ])
    }
    
    private func setupSeeAllButton() {
        seeAllButton.isHidden = true
        seeAllButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            seeAllButton.trailingAnchor.constraint(
                equalTo: headingWraper.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            seeAllButton.topAnchor.constraint(
                equalTo: headingWraper.topAnchor,
                constant: Constants.Padding.pd12
            ),
        ])
    }

    private func setupAddMedicineButton() {
        addMedicineButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            addMedicineButton.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: -Constants.Padding.pd12
            ),
            addMedicineButton.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            addMedicineButton.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            addMedicineButton.heightAnchor.constraint(
                equalToConstant: buttonHeight
            ),
        ])

        addMedicineButton.addTarget(
            self,
            action: #selector(didTapAddButton(_:)),
            for: .touchUpInside
        )
    }

    @objc func didTapAddButton(_ sender: UIButton) {
        onTapAddMedicine?()
    }

    private func setupMedicineTable() {
        medicinesTable.dataSource = self
        medicinesTable.delegate = self
        medicinesTable.rowHeight = Constants.Height.ht80
        medicinesTable.separatorStyle = .none
        medicinesTable.isScrollEnabled = false
        medicinesTable.translatesAutoresizingMaskIntoConstraints = false
        tableHeightConstraint = medicinesTable.heightAnchor.constraint(equalToConstant: 0)
        NSLayoutConstraint.activate([
            medicinesTable.topAnchor.constraint(
                equalTo: headingWraper.bottomAnchor
            ),
            medicinesTable.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            medicinesTable.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            medicinesTable.bottomAnchor.constraint(
                lessThanOrEqualTo: addMedicineButton.topAnchor
            ),
            tableHeightConstraint,
        ])
    }

    private func updateTableHeight() {
        medicinesTable.layoutIfNeeded()
        let contentHeight = medicinesTable.contentSize.height
        let tableHeight = min(contentHeight, maxTableHeight)
        tableHeightConstraint.constant = tableHeight
        medicinesTable.isScrollEnabled = contentHeight > maxTableHeight
        let totalHeight = headingHeight + tableHeight + Constants.Padding.pd12 + buttonHeight + Constants.Padding.pd12
        containerHeightConstraint.constant = totalHeight
        invalidateIntrinsicContentSize()
        superview?.setNeedsLayout()
        superview?.layoutIfNeeded()
        onHeightChange?()
    }

    func reloadMedicines(_ sender: UIButton?) {
        if sender != nil {
            medicinesTable.insertRows(
                at: [IndexPath(row: 0, section: 0)],
                with: .automatic
            )
        } else {
            medicinesTable.reloadData()
        }

        Task {@MainActor [weak self] in
            self?.updateHeading()
            self?.updateTableHeight()
        }
    }
    
    func updateHeading() {
        headingLabel.text = "Medicines\(reminderItems.count == 0 ? "" : " (\(reminderItems.count))")"
        seeAllButton.isHidden = reminderItems.count == 0
    }
}

extension ScheduledMedicinesListView: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return reminderItems.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = UITableViewCell()
        let contents = MedicineRowView(contentType: .reminderItem, reminderItem: reminderItems[indexPath.row])
        contents.translatesAutoresizingMaskIntoConstraints = false
        cell.contentView.addSubview(contents)
        NSLayoutConstraint.activate([
            contents.leadingAnchor.constraint(
                equalTo: cell.contentView.leadingAnchor
            ),
            contents.trailingAnchor.constraint(
                equalTo: cell.contentView.trailingAnchor
            ),
            contents.topAnchor.constraint(
                equalTo: cell.contentView.topAnchor
            ),
            contents.bottomAnchor.constraint(
                equalTo: cell.contentView.bottomAnchor
            ),
        ])
        contents.configure(
            title: reminderItems[indexPath.row].medicine.brandName,
            subTitle: reminderItems[indexPath.row].medicine.genericName,
            strength: reminderItems[indexPath.row].medicine.strength
        )
        return cell
    }
}

extension ScheduledMedicinesListView: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] (action, view, completionHandler) in
            self?.reminderItems.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            
            Task {@MainActor [weak self] in
                self?.updateHeading()
                self?.updateTableHeight()
            }
            completionHandler(true)
        }
        deleteAction.image = UIImage(systemName: "trash")
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}
