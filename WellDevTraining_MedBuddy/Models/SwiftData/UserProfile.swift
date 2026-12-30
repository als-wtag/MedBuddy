import Foundation
import SwiftData

@Model
class UserProfile {
    @Attribute(.unique) var id: UUID
    var firstName: String
    var lastName: String?
    var email: String?
    var dateOfBirth: Date?
    var gender: Gender?
    var profileImage: Data?

    init(
        id: UUID = UUID(),
        firstName: String,
        lastName: String? = nil,
        email: String? = nil,
        phoneNumber: String? = nil,
        dateOfBirth: Date? = nil,
        gender: Gender? = nil,
        profileImage: Data? = nil
    ) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.dateOfBirth = dateOfBirth
        self.gender = gender
        self.profileImage = profileImage
    }
}

enum Gender: String, Codable, CaseIterable {
    case male
    case female
    case other
    case preferNotToSay
}
