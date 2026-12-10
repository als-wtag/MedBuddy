import UIKit

class MedicineRowView: UIView {
    
    private let medicineIcon = UIImageView()
    private let medicineTextWraper = UIStackView()
    private let medicineLabel = UILabel()
    private let medicineSubLabel = UILabel()
    
    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupMedicineIcon()
        setupMedicineTextWraper()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([heightAnchor.constraint(equalToConstant: Constants.Height.ht80)])
    }
    
    private func addSubviews() {
        addSubview(medicineIcon)
        addSubview(medicineTextWraper)
    }
    
    private func setupMedicineIcon() {
        medicineIcon.translatesAutoresizingMaskIntoConstraints = false
        medicineIcon.image = UIImage.tablet
        NSLayoutConstraint.activate([
            medicineIcon.heightAnchor.constraint(equalToConstant: Constants.Height.ht60),
            medicineIcon.widthAnchor.constraint(equalToConstant: Constants.Height.ht60),
            medicineIcon.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.Padding.pd20),
            medicineIcon.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    private func setupMedicineLabel() {
        medicineLabel.font = UIFont.systemFont(ofSize: Constants.FontSize.ft16, weight: .semibold)
        medicineLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupMedicineSubLabel() {
        medicineSubLabel.font = UIFont.systemFont(ofSize: Constants.FontSize.ft16, weight: .regular)
        medicineSubLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupMedicineTextWraper() {
        medicineTextWraper.axis = .vertical
        medicineTextWraper.translatesAutoresizingMaskIntoConstraints = false
        setupMedicineLabel()
        setupMedicineSubLabel()
        medicineTextWraper.addArrangedSubview(medicineLabel)
        medicineTextWraper.addArrangedSubview(medicineSubLabel)
        NSLayoutConstraint.activate([
            medicineTextWraper.leadingAnchor.constraint(equalTo: medicineIcon.trailingAnchor, constant: Constants.Padding.pd24),
            medicineTextWraper.centerYAnchor.constraint(equalTo: centerYAnchor),
        ])
    }
    
    func configure(title: String, subTitle: String, imageText: String = "tablet") {
        medicineLabel.text = title
        medicineSubLabel.text = subTitle
        medicineIcon.image = UIImage(named: imageText)
    }
}
