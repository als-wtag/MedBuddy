enum ButtonStyle {
    case primary
    case secondary
}

enum Weekday: String, Codable, CaseIterable {
    case sunday, monday, tuesday, wednesday
    case thursday, friday, saturday
}

enum ApiError: Error {
    case networkError
    case invalidURL
}

enum ServerURL: String {
    case base = "https://drug-database-api.onrender.com/api"
}

enum APIResponse {
    case success(MedicinesResponse?)
    case error(ApiError)
}
