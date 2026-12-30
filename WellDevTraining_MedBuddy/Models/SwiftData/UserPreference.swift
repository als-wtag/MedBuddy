import Foundation
import SwiftData

@Model
class UserPreferences {
    @Attribute(.unique) var id: UUID
    var isNotificationEnabled: Bool
    var language: String
    var theme: AppTheme

    init(
        id: UUID = UUID(),
        isNotificationEnabled: Bool = true,
        isSoundEnabled: Bool = true,
        language: String = "en",
        theme: AppTheme = .system
    ) {
        self.id = id
        self.isNotificationEnabled = isNotificationEnabled
        self.language = language
        self.theme = theme
    }
}

enum AppTheme: String, Codable, CaseIterable {
    case light
    case dark
    case system
}
