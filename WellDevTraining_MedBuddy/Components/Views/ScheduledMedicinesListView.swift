import UIKit

class ScheduledMedicinesListView: UIView {

    var count: Int = 0
    var medicines: [Medicine] = []

    let headingWraper = UIView()
    private var addMedicineButton = DashedButton()
    private let plansTable = UITableView()
    private var tableHeightConstraint: NSLayoutConstraint!
    private var containerHeightConstraint: NSLayoutConstraint!
    private let maxTableHeight: CGFloat = Constants.Height.ht80 * 3
    private let headingHeight: CGFloat = Constants.Height.ht30
    private let buttonHeight: CGFloat = Constants.Height.ht54

    var onHeightChange: (() -> Void)?
    var onTapAddMedicine: (() -> Void)?

    init() {
        super.init(frame: .zero)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false

        setupHeading()
        setupAddMedicineButton()
        setupMedicineTable()

        containerHeightConstraint = heightAnchor.constraint(
            equalToConstant: headingHeight + buttonHeight
                + Constants.Padding.pd12
        )

        containerHeightConstraint.isActive = true
    }

    private func setupHeading() {
        addSubview(headingWraper)
        headingWraper.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            headingWraper.leadingAnchor.constraint(equalTo: leadingAnchor),
            headingWraper.trailingAnchor.constraint(equalTo: trailingAnchor),
            headingWraper.topAnchor.constraint(equalTo: topAnchor),
            headingWraper.heightAnchor.constraint(
                equalToConstant: headingHeight
            ),
        ])

        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        headingWraper.addSubview(label)

        label.text = "Medicines"
        label.font = UIFont.PlusJakartaSansMedium(size: Constants.FontSize.ft16)

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(
                equalTo: headingWraper.leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            label.topAnchor.constraint(
                equalTo: headingWraper.topAnchor,
                constant: Constants.Padding.pd12
            ),
        ])

        let button = LinkButton(
            title: "See all",
            systemImageName: "star"
        )
        button.isHidden = true

        button.translatesAutoresizingMaskIntoConstraints = false
        headingWraper.addSubview(button)

        NSLayoutConstraint.activate([
            button.trailingAnchor.constraint(
                equalTo: headingWraper.trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            button.topAnchor.constraint(
                equalTo: headingWraper.topAnchor,
                constant: Constants.Padding.pd12
            ),
        ])
    }

    private func setupAddMedicineButton() {
        addSubview(addMedicineButton)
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
//        count += 1
        onTapAddMedicine?()
//        reloadMedicines(sender)
    }

    private func setupMedicineTable() {
        addSubview(plansTable)

        plansTable.dataSource = self
        plansTable.delegate = self

        plansTable.rowHeight = Constants.Height.ht80
        plansTable.separatorStyle = .none
        plansTable.isScrollEnabled = false

        plansTable.translatesAutoresizingMaskIntoConstraints = false

        tableHeightConstraint = plansTable.heightAnchor.constraint(
            equalToConstant: 0
        )

        NSLayoutConstraint.activate([
            plansTable.topAnchor.constraint(
                equalTo: headingWraper.bottomAnchor
            ),
            plansTable.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            plansTable.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            plansTable.bottomAnchor.constraint(
                lessThanOrEqualTo: addMedicineButton.topAnchor
            ),
            tableHeightConstraint,
        ])
    }

    private func updateTableHeight() {
        plansTable.layoutIfNeeded()

        let contentHeight = plansTable.contentSize.height

        let tableHeight = min(contentHeight, maxTableHeight)

        tableHeightConstraint.constant = tableHeight

        plansTable.isScrollEnabled = contentHeight > maxTableHeight

        let totalHeight =
            headingHeight + tableHeight + Constants.Padding.pd12 + buttonHeight
            + Constants.Padding.pd12

        containerHeightConstraint.constant = totalHeight

        invalidateIntrinsicContentSize()
        superview?.setNeedsLayout()
        superview?.layoutIfNeeded()

        onHeightChange?()
    }

    func reloadMedicines(_ sender: UIButton?) {
        if sender != nil {
            plansTable.insertRows(
                at: [IndexPath(row: 0, section: 0)],
                with: .automatic
            )
        } else {
            plansTable.reloadData()
        }

        DispatchQueue.main.async { [weak self] in
            self?.updateTableHeight()
        }
    }
}

extension ScheduledMedicinesListView: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return medicines.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = UITableViewCell()
        let contents = MedicineRowView()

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
            title: medicines[indexPath.row].brandName,
            subTitle: medicines[indexPath.row].genericName,
            strength: medicines[indexPath.row].strength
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
}
