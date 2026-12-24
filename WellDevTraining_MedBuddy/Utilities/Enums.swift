import Foundation

enum ButtonStyle {
    case primary
    case secondary
}

enum Weekday: Int, CaseIterable, Codable {
    case sunday = 1
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    case saturday

    var shortName: String {
        switch self {
        case .sunday: "S"
        case .monday: "M"
        case .tuesday: "T"
        case .wednesday: "W"
        case .thursday: "T"
        case .friday: "F"
        case .saturday: "S"
        }
    }
}

enum ApiError: Error {
    case networkError
    case invalidURL
}

enum APIResponse {
    case success(MedicinesResponse?)
    case error(ApiError)
}

enum ScreenTabs {
    static let home = 0
    static let medicines = 1
    static let plans = 2
    static let calendar = 3
    static let profile = 4
}

enum MedicationLogStatus: String, Codable {
    case pending
    case taken
    case skipped
    case missed
}
