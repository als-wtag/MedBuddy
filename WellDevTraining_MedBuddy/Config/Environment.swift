import Foundation

enum Environment {
    private static let infoDictionary = Bundle.main.infoDictionary ?? [:]

    static let apiBaseURL: String = {
        guard let value = infoDictionary["API_BASE_URL"] as? String else {
            fatalError("API_BASE_URL is missing")
        }
        return value
    }()

    static let apiKey: String = {
        guard let value = infoDictionary["API_KEY"] as? String else {
            fatalError("API_KEY is missing")
        }
        return value
    }()
}
