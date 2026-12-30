import UIKit

class UpcomingMedicinesView: UIView {
    private let upcomingMedicinesCardHeaderStack = UIStackView()
    private let upcomingMedicinesCardLabel = UILabel()
    private let seeAllUpcomingMedicinesButton = LinkButton()
    private let upcomingMedicinesTable = UITableView(
        frame: .zero,
        style: .grouped
    )
    private var upcomingMedicinesTableSections: [Section] = []

    init(showHeaderStack: Bool = true) {
        super.init(frame: .zero)
        setupView(showHeaderStack)
        addSubviews()
        if showHeaderStack {
            setupTopStack()
        }
        setupUpcomingMedicinesTable()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView(_ showHeaderStack: Bool) {
        if showHeaderStack {
            layer.cornerRadius = Constants.Radius.rd12
            layer.borderWidth = Constants.StrokeWidth.st1
            layer.borderColor = UIColor.medbuddyPrimaryCardBorder.cgColor
        }
        backgroundColor = .medbuddySecondaryCardBackground
        translatesAutoresizingMaskIntoConstraints = false
    }

    private func addSubviews() {
        addSubview(upcomingMedicinesCardHeaderStack)
        addSubview(upcomingMedicinesTable)
    }

    private func setupTopStack() {
        upcomingMedicinesCardLabel.text = String(localized: "Upcoming Medicines")
        upcomingMedicinesCardLabel.font = UIFont.PlusJakartaSansRegular(
            size: Constants.FontSize.ft19
        )
        upcomingMedicinesCardHeaderStack
            .translatesAutoresizingMaskIntoConstraints = false
        upcomingMedicinesCardHeaderStack.axis = .horizontal
        upcomingMedicinesCardHeaderStack.addArrangedSubview(
            upcomingMedicinesCardLabel
        )
        upcomingMedicinesCardHeaderStack.addArrangedSubview(
            seeAllUpcomingMedicinesButton
        )
        seeAllUpcomingMedicinesButton.configure(
            title: String(localized: "See All"),
            systemImageName: "chevron.forward"
        )
        upcomingMedicinesCardHeaderStack.alignment = .center
        upcomingMedicinesCardHeaderStack.distribution = .equalSpacing
        upcomingMedicinesCardHeaderStack.heightAnchor.constraint(
            equalToConstant: Constants.Height.ht25
        ).isActive = true
        NSLayoutConstraint.activate([
            upcomingMedicinesCardHeaderStack.topAnchor.constraint(
                equalTo: topAnchor,
                constant: Constants.Padding.pd20
            ),
            upcomingMedicinesCardHeaderStack.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            upcomingMedicinesCardHeaderStack.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
        ])
    }

    private func setupUpcomingMedicinesTable() {
        upcomingMedicinesTable.backgroundColor = .clear
        upcomingMedicinesTable.register(
            TableSectionHeader.self,
            forHeaderFooterViewReuseIdentifier: TableSectionHeader
                .reuseIdentifier
        )
        upcomingMedicinesTable.dataSource = self
        upcomingMedicinesTable.delegate = self
        upcomingMedicinesTable.rowHeight = Constants.Height.ht80
        upcomingMedicinesTable.translatesAutoresizingMaskIntoConstraints = false
        upcomingMedicinesTable.sectionHeaderTopPadding = Constants.Padding.pd0
        upcomingMedicinesTable.separatorStyle = .none

        NSLayoutConstraint.activate([
            upcomingMedicinesTable.topAnchor.constraint(
                equalTo: upcomingMedicinesCardHeaderStack.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            upcomingMedicinesTable.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            upcomingMedicinesTable.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            upcomingMedicinesTable.bottomAnchor.constraint(
                equalTo: bottomAnchor
            ),
        ])
        upcomingMedicinesTable.register(MedicineTableViewCell.self,forCellReuseIdentifier: MedicineTableViewCell.identifier)
    }

    func addTargetToSeeAll(target: Any, selector: Selector) {
        seeAllUpcomingMedicinesButton.addTarget(
            target,
            action: selector,
            for: .touchUpInside
        )
    }

    func configureSections(sections: [Section]) {
        self.upcomingMedicinesTableSections = sections
        upcomingMedicinesTable.reloadData()
    }
}

extension UpcomingMedicinesView: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return upcomingMedicinesTableSections.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return upcomingMedicinesTableSections[section].items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: MedicineTableViewCell.identifier, for: indexPath) as? MedicineTableViewCell else {
            return UITableViewCell()
        }
        let medicationLog = upcomingMedicinesTableSections[indexPath.section].items[indexPath.row]
        let timeStr = formatTimeString(for: medicationLog.reminder)
        cell.configure(
            contentType: .medicationLogItem,
            brandName: medicationLog.reminder.medicine.brandName,
            genericName: medicationLog.reminder.medicine.genericName,
            strength: medicationLog.reminder.medicine.strength,
            scheduleInfo: "\(medicationLog.reminder.dosage) - \(timeStr)",
            status: medicationLog.status
        )
        return cell
    }

    func formatTimeString(for reminderItem: ReminderItem) -> String {
        let reminderTimeString = String(
            format: "%2d:%02d%@",
            (reminderItem.schedule.hour % 12 == 0
                ? 12 : reminderItem.schedule.hour % 12),
            reminderItem.schedule.minute,
            reminderItem.schedule.hour >= 12 ? "PM" : "AM"
        )
        return reminderTimeString
    }
}

extension UpcomingMedicinesView: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func tableView(
        _ tableView: UITableView,
        viewForHeaderInSection section: Int
    ) -> UIView? {
        guard
            let header = upcomingMedicinesTable.dequeueReusableHeaderFooterView(
                withIdentifier: TableSectionHeader.reuseIdentifier
            ) as? TableSectionHeader
        else {
            return nil
        }
        header.configure(
            title: upcomingMedicinesTableSections[section].title,
            image: upcomingMedicinesTableSections[section].image
        )
        return header
    }
}
