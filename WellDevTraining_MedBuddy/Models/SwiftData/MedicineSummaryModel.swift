import Foundation
import SwiftData

@Model
class MedicineSummary {
    @Attribute(.unique) var id: UUID
    var brandName: String
    var genericName: String?
    var dosageForm: String?
    var strength: String?
    var manufacturer: String?
    
    init(id: UUID = UUID(), brandName: String, genericName: String? = nil, dosageForm: String? = nil, strength: String? = nil, manufacturer: String? = nil) {
        self.id = id
        self.brandName = brandName
        self.genericName = genericName
        self.dosageForm = dosageForm
        self.strength = strength
        self.manufacturer = manufacturer
    }
    
    init(from medicine: Medicine) {
        self.id = UUID()
        self.brandName = medicine.brandName
        self.genericName = medicine.genericName
        self.dosageForm = medicine.dosageForm
        self.strength = medicine.strength
        self.manufacturer = medicine.manufacturer
    }
}
