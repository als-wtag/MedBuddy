import UIKit

enum ScheduleMedicineMode {
    case new
    case edit
}

class FinalizeSchedulingViewController: UIViewController {
    private var medicineInfo: MedicineSummary
    private var selectedWeekdays = Set<Weekday>()
    private var reminderHasEndDate = false
    private let scrollViewWrapper = UIScrollView()
    private let contentStack = UIStackView()
    private let medicineSummary = MedicineSummaryView()
    private let medicineDosageField = TextFieldView()
    private let reminderTimePicker = UIDatePicker()
    private let reminderStartDatePicker = UIDatePicker()
    private let reminderEndDatePicker = UIDatePicker()
    private let reminderEndDateSwitch = UISwitch()
    private let enableReminderSwitch = UISwitch()
    private let everydaySwitch = UISwitch()
    private let repeatDaysStack = UIStackView()
    private let weekdayStack = UIStackView()
    private var weekdayButtons: [UIButton] = []
    private let saveButton = FilledButton()
    private var viewMode: ScheduleMedicineMode
    private var reminderItem: ReminderItem?
    
    var onReminderSaved: ((ReminderItem) -> Void)?
    
    init(medicineInfo: MedicineSummary, viewMode: ScheduleMedicineMode = .new, reminderItem: ReminderItem? = nil) {
        self.medicineInfo = medicineInfo
        self.viewMode = viewMode
        self.reminderItem = reminderItem
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupReminderFields()
        setupWeekdays()
        setupRepeatDays()
        buildScheduleMedicineForm()
        setupSchedulingActions()
        if let reminderItem {
            populateFields(reminderItem)
        }
    }
    
    
    private func populateFields(_ reminderItem: ReminderItem) {
        medicineSummary.configure(medicine: reminderItem.medicine)
        medicineDosageField.textField.text = reminderItem.dosage
        
        var components = DateComponents()
        components.hour = reminderItem.schedule.hour
        components.minute = reminderItem.schedule.minute
        if let targetDate = Calendar.current.date(from: components) {
            reminderTimePicker.setDate(targetDate, animated: true)
        }
        

        selectedWeekdays = Set(reminderItem.schedule.weekdays)
        updateWeekdayButtons()
        if selectedWeekdays.count == Weekday.allCases.count {
            everydaySwitch.isOn = true
        }
        
        reminderStartDatePicker.setDate(reminderItem.schedule.startDate, animated: true)
        
        if let endDate = reminderItem.schedule.endDate {
            reminderHasEndDate = true
            reminderEndDateSwitch.isOn = true
            reminderEndDatePicker.setDate(endDate, animated: true)
        }
        enableReminderSwitch.isOn = reminderItem.isReminderEnabled
    }

    private func setupView() {
        title = String(localized: "Schedule Medicine")
        navigationItem.largeTitleDisplayMode = .never
        view.addSubview(scrollViewWrapper)
        view.addSubview(saveButton)
        view.backgroundColor = .systemBackground

        scrollViewWrapper.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        contentStack.axis = .vertical
        contentStack.spacing = Constants.Padding.pd20

        scrollViewWrapper.addSubview(contentStack)
        
        saveButton.configure(style: .primary, title: viewMode == .new ? String(localized: "Add Medicine") : String(localized: "Save Changes"), systemImageName: "checkmark")
        saveButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollViewWrapper.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollViewWrapper.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            scrollViewWrapper.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            scrollViewWrapper.bottomAnchor.constraint(
                equalTo: saveButton.topAnchor,
                constant: -Constants.Padding.pd12
            ),

            contentStack.topAnchor.constraint(
                equalTo: scrollViewWrapper.contentLayoutGuide.topAnchor,
                constant: Constants.Padding.pd20
            ),
            contentStack.leadingAnchor.constraint(
                equalTo: scrollViewWrapper.contentLayoutGuide.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            contentStack.trailingAnchor.constraint(
                equalTo: scrollViewWrapper.contentLayoutGuide.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            contentStack.bottomAnchor.constraint(
                equalTo: scrollViewWrapper.contentLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd24
            ),
            contentStack.widthAnchor.constraint(
                equalTo: scrollViewWrapper.frameLayoutGuide.widthAnchor,
                constant: -Constants.Height.ht40
            ),

            saveButton.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: Constants.Padding.pd20
            ),
            saveButton.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -Constants.Padding.pd20
            ),
            saveButton.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.Padding.pd12
            ),
            saveButton.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht44
            ),
        ])
    }

    private func setupReminderFields() {
        reminderTimePicker.datePickerMode = .time
        reminderTimePicker.preferredDatePickerStyle = .compact

        reminderStartDatePicker.datePickerMode = .date
        reminderStartDatePicker.preferredDatePickerStyle = .compact
        reminderStartDatePicker.date = Calendar.current.startOfDay(for: Date())

        reminderEndDatePicker.datePickerMode = .date
        reminderEndDatePicker.preferredDatePickerStyle = .compact
        reminderEndDatePicker.minimumDate = reminderStartDatePicker.date

        reminderEndDateSwitch.isOn = false
        enableReminderSwitch.isOn = true

        reminderEndDatePicker.isHidden = true
    }

    private func buildScheduleMedicineForm() {
        medicineSummary.translatesAutoresizingMaskIntoConstraints = false
        medicineSummary.configure(medicine: medicineInfo)
        NSLayoutConstraint.activate([
            medicineSummary.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht100
            )
        ])
        contentStack.addArrangedSubview(medicineSummary)
        medicineDosageField.configure(
            label: String(localized: "Dosage"),
            placeholder: "\(String(localized: "e.g.")) \(String(localized: "1 tablet")), \(String(localized: "5 ml"))"
        )
        contentStack.addArrangedSubview(medicineDosageField)
        contentStack.addArrangedSubview(
            makeSection(
                title: String(localized: "Schedule"),
                views: [
                    makePickerRow(String(localized: "Reminder Time"), picker: reminderTimePicker),
                    repeatDaysStack,
                    makePickerRow(String(localized: "Start Date"), picker: reminderStartDatePicker),
                    makeEndDateRow(),
                ]
            )
        )
        contentStack.addArrangedSubview(
            makeSection(
                title: String(localized: "Notifications"),
                views: [
                    makeSwitchRow(
                        String(localized: "Enable Reminder"),
                        control: enableReminderSwitch
                    )
                ]
            )
        )
    }

    private func makeSection(title: String, views: [UIView]) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.PlusJakartaSansMedium(
            size: Constants.FontSize.ft16
        )
        let stack = UIStackView(arrangedSubviews: [titleLabel] + views)
        stack.axis = .vertical
        stack.spacing = Constants.Padding.pd8
        return stack
    }

    private func makeFieldRow(_ title: String, field: UITextField) -> UIView {
        let label = makeLabel(title)
        let stack = UIStackView(arrangedSubviews: [label, field])
        stack.axis = .vertical
        stack.spacing = Constants.Padding.pd8
        return stack
    }

    private func makePickerRow(_ title: String, picker: UIDatePicker) -> UIView
    {
        let label = makeLabel(title)
        let stack = UIStackView(arrangedSubviews: [label, picker])
        stack.axis = .vertical
        stack.spacing = Constants.Padding.pd8
        return stack
    }

    private func makeSwitchRow(_ title: String, control: UISwitch) -> UIView {
        let label = makeLabel(title)
        let stack = UIStackView(arrangedSubviews: [label, control])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = Constants.Padding.pd8

        return stack
    }

    private func makeLabel(_ title: String) -> UILabel {
        let label = UILabel()
        label.text = title
        label.font = UIFont.PlusJakartaSansMedium(
            size: Constants.FontSize.ft14
        )
        label.textColor = .secondaryLabel
        return label
    }
    
    private func setupRepeatDays() {
        everydaySwitch.isOn = false
        everydaySwitch.addTarget(
            self,
            action: #selector(everydaySwitchChanged),
            for: .valueChanged
        )
        let titleLabel = makeLabel(String(localized: "Repeat days"))
        let headerStack = UIStackView(
            arrangedSubviews: [
                titleLabel,
                makeSwitchRow(String(localized: "Everyday"), control: everydaySwitch)
            ]
        )
        headerStack.axis = .horizontal
        headerStack.alignment = .center
        headerStack.distribution = .equalSpacing
        repeatDaysStack.axis = .vertical
        repeatDaysStack.spacing = Constants.Padding.pd12
        repeatDaysStack.addArrangedSubview(headerStack)
        repeatDaysStack.addArrangedSubview(weekdayStack)
    }
    
    @objc private func everydaySwitchChanged() {
        if everydaySwitch.isOn {
            selectedWeekdays = Set(Weekday.allCases)
        } else {
            selectedWeekdays.removeAll()
        }

        updateWeekdayButtons()
    }

    private func setupWeekdays() {
        weekdayStack.axis = .horizontal
        weekdayStack.distribution = .equalSpacing
        weekdayStack.alignment = .center
        for day in Weekday.allCases {
            let weekDayButton = UIButton(type: .system)
            weekDayButton.setTitle(day.shortName, for: .normal)
            weekDayButton.titleLabel?.font = UIFont.PlusJakartaSansSemiBold(
                size: Constants.FontSize.ft13
            )
            weekDayButton.backgroundColor = .secondarySystemBackground
            weekDayButton.setTitleColor(.secondaryLabel, for: .normal)
            weekDayButton.layer.cornerRadius = Constants.Height.ht36 / 2
            weekDayButton.clipsToBounds = true
            weekDayButton.widthAnchor.constraint(
                equalToConstant: Constants.Height.ht36
            ).isActive = true

            weekDayButton.heightAnchor.constraint(
                equalToConstant: Constants.Height.ht36
            ).isActive = true
            weekDayButton.tag = day.rawValue
            weekDayButton.addTarget(
                self,
                action: #selector(weekdayTapped(_:)),
                for: .touchUpInside
            )
            weekdayButtons.append(weekDayButton)
            weekdayStack.addArrangedSubview(weekDayButton)
        }
    }

    private func updateWeekdayButtons() {
        for button in weekdayButtons {
            guard let day = Weekday(rawValue: button.tag) else { continue }
            let isSelected = selectedWeekdays.contains(day)
            button.backgroundColor =
                isSelected
                ? .primary
                : .secondarySystemBackground
            button.setTitleColor(
                isSelected ? .white : .secondaryLabel,
                for: .normal
            )
        }
    }

    private func makeEndDateRow() -> UIView {
        let toggleRow = makeSwitchRow(
            String(localized: "Set End Date"),
            control: reminderEndDateSwitch
        )
        let stack = UIStackView(
            arrangedSubviews: [
                toggleRow,
                reminderEndDatePicker,
            ]
        )
        stack.axis = .vertical
        stack.spacing = Constants.Padding.pd10
        return stack
    }

    private func setupSchedulingActions() {
        saveButton.addTarget(
            self,
            action: #selector(saveMedicine),
            for: .touchUpInside
        )

        reminderEndDateSwitch.addTarget(
            self,
            action: #selector(endDateSwitchChanged),
            for: .valueChanged
        )

        reminderStartDatePicker.addTarget(
            self,
            action: #selector(startDateChanged),
            for: .valueChanged
        )
    }

    @objc private func weekdayTapped(_ sender: UIButton) {
        guard let day = Weekday(rawValue: sender.tag) else { return }

        if selectedWeekdays.contains(day) {
            selectedWeekdays.remove(day)
        } else {
            selectedWeekdays.insert(day)
        }

        everydaySwitch.isOn =
            selectedWeekdays.count == Weekday.allCases.count

        updateWeekdayButtons()
    }

    @objc private func endDateSwitchChanged() {
        reminderHasEndDate = reminderEndDateSwitch.isOn
        reminderEndDatePicker.isHidden = !reminderHasEndDate
    }

    @objc private func startDateChanged() {
        reminderEndDatePicker.minimumDate = reminderStartDatePicker.date
        if reminderEndDatePicker.date < reminderStartDatePicker.date {
            reminderEndDatePicker.date = reminderStartDatePicker.date
        }
    }

    @objc private func saveMedicine() {
        let reminderTime = Calendar.current.dateComponents(
            [.hour, .minute],
            from: reminderTimePicker.date
        )

        let reminderItem = ReminderItem(
            id: self.reminderItem?.id ?? UUID(),
            medicine: medicineInfo,
            dosage: medicineDosageField.textField.text?.trimmingCharacters(
                in: .whitespacesAndNewlines
            ) ?? "",
            schedule: MedicationSchedule(
                startDate: reminderStartDatePicker.date,
                endDate: reminderHasEndDate ? reminderEndDatePicker.date : nil,
                weekdays: selectedWeekdays.sorted {
                    $0.rawValue < $1.rawValue
                },
                hour: reminderTime.hour ?? 0,
                minute: reminderTime.minute ?? 0
            ),
            isReminderEnabled: enableReminderSwitch.isOn
        )
        onReminderSaved?(reminderItem)
    }
}
