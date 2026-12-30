import Foundation
import SwiftData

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

@Model
class MedicationSchedule {
    var startDate: Date
    var endDate: Date?
    var weekdays: [Weekday]
    var hour: Int
    var minute: Int
    
    init(startDate: Date, endDate: Date? = nil, weekdays: [Weekday], hour: Int, minute: Int) {
        self.startDate = startDate
        self.endDate = endDate
        self.weekdays = weekdays
        self.hour = hour
        self.minute = minute
    }
}
