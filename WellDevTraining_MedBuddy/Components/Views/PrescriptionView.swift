import UIKit
import PhotosUI

class PrescriptionView: UIView {
    private let headingWraper = UIView()
    private let addPrescriptionButton = DashedButton()
    let prescriptionImageView = UIImageView()
    private let clearButton = UIButton(type: .system)
    private(set) var selectedImage: UIImage?
    var onTapAddPrescription: ((PHPickerViewController) -> ())?

    init() {
        super.init(frame: .zero)
        setupView()
        addSubviews()
        setupHeading()
        setupAddMedicineButton()
        setupPrescriptionImage()
        setupClearButton()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) not implemented")
    }

    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func addSubviews() {
        addSubview(headingWraper)
        addSubview(addPrescriptionButton)
        addSubview(prescriptionImageView)
        addSubview(clearButton)
    }

    private func setupHeading() {
        headingWraper.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            headingWraper.leadingAnchor.constraint(equalTo: leadingAnchor),
            headingWraper.trailingAnchor.constraint(equalTo: trailingAnchor),
            headingWraper.topAnchor.constraint(equalTo: topAnchor),
            headingWraper.heightAnchor.constraint(equalToConstant: Constants.Height.ht30)
        ])
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        headingWraper.addSubview(label)
        label.text = "\(String(localized: "Prescription")) (\(String(localized: "Optional"))"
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
    }

    private func setupAddMedicineButton() {
        addPrescriptionButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            addPrescriptionButton.topAnchor.constraint(
                equalTo: headingWraper.bottomAnchor,
                constant: Constants.Padding.pd12
            ),
            addPrescriptionButton.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            addPrescriptionButton.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            addPrescriptionButton.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
        addPrescriptionButton.configure(
            title: String(localized: "Add Prescription"),
            systemImageName: "photo.badge.plus"
        )
        addPrescriptionButton.addTarget(
            self,
            action: #selector(didTapAddButton),
            for: .touchUpInside
        )
    }

    private func setupPrescriptionImage() {
        prescriptionImageView.translatesAutoresizingMaskIntoConstraints = false
        prescriptionImageView.contentMode = .scaleAspectFill
        prescriptionImageView.clipsToBounds = true
        prescriptionImageView.layer.cornerRadius = Constants.Radius.rd12
        prescriptionImageView.isHidden = true
        NSLayoutConstraint.activate([
            prescriptionImageView.topAnchor.constraint(
                equalTo: headingWraper.bottomAnchor,
                constant: Constants.Padding.pd8
            ),
            prescriptionImageView.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.Padding.pd12
            ),
            prescriptionImageView.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.Padding.pd12
            ),
            prescriptionImageView.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: -Constants.Padding.pd12
            )
        ])
    }

    private func setupClearButton() {
        clearButton.translatesAutoresizingMaskIntoConstraints = false
        clearButton.setImage(
            UIImage(systemName: "xmark.circle.fill"),
            for: .normal
        )
        clearButton.tintColor = .white
        clearButton.backgroundColor = .black.withAlphaComponent(Constants.Opacity.op60)
        clearButton.layer.cornerRadius = Constants.Radius.rd16
        clearButton.clipsToBounds = true
        clearButton.isHidden = true
        NSLayoutConstraint.activate([
            clearButton.topAnchor.constraint(
                equalTo: prescriptionImageView.topAnchor,
                constant: Constants.Padding.pd8
            ),
            clearButton.trailingAnchor.constraint(
                equalTo: prescriptionImageView.trailingAnchor,
                constant: -Constants.Padding.pd8
            ),
            clearButton.widthAnchor.constraint(equalToConstant: Constants.Height.ht32),
            clearButton.heightAnchor.constraint(equalToConstant: Constants.Height.ht32)
        ])
        clearButton.addTarget(
            self,
            action: #selector(didTapClearButton),
            for: .touchUpInside
        )
    }
    
    func displayImage(_ image: UIImage?) {
        guard let image else { return }
        selectedImage = image
        prescriptionImageView.image = image
        addPrescriptionButton.isHidden = true
        prescriptionImageView.isHidden = false
        clearButton.isHidden = false
    }
    
    @objc private func didTapAddButton() {
        var configuration = PHPickerConfiguration()
        configuration.filter = .images
        configuration.selectionLimit = 1
        let picker = PHPickerViewController(configuration: configuration)
        picker.delegate = self
        onTapAddPrescription?(picker)
    }

    @objc private func didTapClearButton() {
        selectedImage = nil
        prescriptionImageView.image = nil
        prescriptionImageView.isHidden = true
        clearButton.isHidden = true
        addPrescriptionButton.isHidden = false
    }
}

extension PrescriptionView: PHPickerViewControllerDelegate {

    func picker(
        _ picker: PHPickerViewController,
        didFinishPicking results: [PHPickerResult]
    ) {
        picker.dismiss(animated: true)
        guard let provider = results.first?.itemProvider,
              provider.canLoadObject(ofClass: UIImage.self) else {
            return
        }
        provider.loadObject(ofClass: UIImage.self) { [weak self] object, error in
            guard let image = object as? UIImage else { return }
            Task { @MainActor in
                self?.displayImage(image)
            }
        }
    }
}
