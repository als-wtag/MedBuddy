import UIKit

class ScheduledMedicinesListView: UIView {
    
    var count: Int = 0

    let headingWraper = UIView()

    private var addMedicineButton = DashedButton()
    private var addPrescriptioButton = DashedButton()
    private let plansTable = UITableView()

    private var tableHeightConstraint: NSLayoutConstraint!
    private var containerHeightConstraint: NSLayoutConstraint!

    private let maxTableHeight: CGFloat = 240
    private let headingHeight: CGFloat = 30
    private let buttonHeight: CGFloat = 54

    var onHeightChange: (() -> Void)?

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
            equalToConstant: headingHeight + buttonHeight + 12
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
            )
        ])

        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        headingWraper.addSubview(label)

        label.text = "Medicines"
        label.font = UIFont.PlusJakartaSansMedium(size: 16)

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(
                equalTo: headingWraper.leadingAnchor,
                constant: 12
            ),
            label.topAnchor.constraint(equalTo: headingWraper.topAnchor, constant: 12)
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
                constant: -12
            ),
            button.topAnchor.constraint(equalTo: headingWraper.topAnchor, constant: 12)
        ])
    }

    private func setupAddMedicineButton() {
        addSubview(addMedicineButton)
        addMedicineButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            addMedicineButton.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: -12
            ),
            addMedicineButton.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: 12
            ),
            addMedicineButton.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -12
            ),
            addMedicineButton.heightAnchor.constraint(
                equalToConstant: buttonHeight
            )
        ])
        
        addMedicineButton.addTarget(self, action: #selector(didTapAddButton(_:)), for: .touchUpInside)
    }
    
    @objc func didTapAddButton(_ sender: UIButton) {
        count += 1
        reloadMedicines(sender)
    }

    private func setupMedicineTable() {
        addSubview(plansTable)

        plansTable.dataSource = self
        plansTable.delegate = self

        plansTable.rowHeight = 80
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
                constant: 12
            ),
            plansTable.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -12
            ),
            plansTable.bottomAnchor.constraint(
                lessThanOrEqualTo: addMedicineButton.topAnchor
            ),
            tableHeightConstraint
        ])
    }
    
    private func updateTableHeight() {
        plansTable.layoutIfNeeded()

        let contentHeight = plansTable.contentSize.height

        let tableHeight = min(contentHeight, maxTableHeight)

        tableHeightConstraint.constant = tableHeight

        plansTable.isScrollEnabled = contentHeight > maxTableHeight
        
        let totalHeight =
            headingHeight +
            tableHeight +
            12 +
            buttonHeight +
            12

        containerHeightConstraint.constant = totalHeight

        invalidateIntrinsicContentSize()
        superview?.setNeedsLayout()
        superview?.layoutIfNeeded()

        onHeightChange?()
    }

    func reloadMedicines(_ sender: UIButton?) {
        if sender != nil {
            plansTable.insertRows(at: [IndexPath(row: 0, section: 0)], with: .automatic)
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
        return count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = UITableViewCell()
        let contents = PlanRowView()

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
            )
        ])

        contents.configure(
            title: "Medicine \(indexPath.row + 1)",
            subTitle: "medicines",
            isActive: false,
            imageText: "capsule_1"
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
