import UIKit

class PrescriptionView: UIView {
    let headingWraper = UIView()
    private var addMedicineButton = DashedButton()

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
    }

    private func setupHeading() {
        addSubview(headingWraper)
        headingWraper.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            headingWraper.leadingAnchor.constraint(equalTo: leadingAnchor),
            headingWraper.trailingAnchor.constraint(equalTo: trailingAnchor),
            headingWraper.topAnchor.constraint(equalTo: topAnchor),
            headingWraper.heightAnchor.constraint(
                equalToConstant: 30
            )
        ])

        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        headingWraper.addSubview(label)

        label.text = "Prescription (Optional)"
        label.font = UIFont.PlusJakartaSansMedium(size: 16)

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(
                equalTo: headingWraper.leadingAnchor,
                constant: 12
            ),
            label.topAnchor.constraint(equalTo: headingWraper.topAnchor, constant: 12)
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
                equalToConstant: 54
            )
        ])
        
        addMedicineButton.addTarget(self, action: #selector(didTapAddButton(_:)), for: .touchUpInside)
    }
    
    @objc func didTapAddButton(_ sender: UIButton) {
    }

}
