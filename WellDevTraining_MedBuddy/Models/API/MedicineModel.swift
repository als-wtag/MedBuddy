import Foundation

struct Medicine: Codable, Identifiable {
    let id: Int?
    let brandName: String
    let type: String?
    let genericName: String?
    let dosageForm: String?
    let strength: String?
    let manufacturer: String?
    let packageContainer: String?
    let packageSize: String?
    let unitPrice: Decimal?

    enum CodingKeys: String, CodingKey {
        case id = "brand_id"
        case brandName = "brand_name"
        case genericName = "generic_name"
        case dosageForm = "dosage_form"
        case strength
        case type
        case manufacturer
        case packageContainer = "package_container"
        case packageSize = "package_size"
        case unitPrice = "unit_price"
    }
}
