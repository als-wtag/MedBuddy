import UIKit

class DashboardGreetingView: UIView {
    
    private let greetingText = UILabel()
    
    init() {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: dashboardGreetingHeight)
        ])
        addSubviews()
        setupGreetingText()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addSubviews() {
        addSubview(greetingText)
    }
    
    private func setupGreetingText() {
        greetingText.text = "Hello,\nSarowar!"
        greetingText.numberOfLines = dashboardGreetingNumberOfLines
        greetingText.textColor = .label
        greetingText.font = UIFont.systemFont(ofSize: dashboardGreetingFontSize, weight: .bold)
        greetingText.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            greetingText.topAnchor.constraint(equalTo: topAnchor),
            greetingText.leadingAnchor.constraint(equalTo: leadingAnchor, constant: standardPadding)
        ])
    }
    
    func configure(text: String, color: UIColor = .label, fontSize: Double = dashboardGreetingFontSize) {
        greetingText.text = text
        greetingText.textColor = color
        greetingText.font = UIFont.systemFont(ofSize: CGFloat(fontSize), weight: .bold)
    }
}
