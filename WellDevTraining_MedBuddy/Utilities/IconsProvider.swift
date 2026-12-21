import Foundation

class IconsProvider {
    static func getMedicineIconImageText(dosageType: String?) -> String {
        guard let dosageType else {
            return "tablet"
        }
        if dosageType == "Capsule" {
            return "capsuleJar"
        }
        if dosageType == "Injection" {
            return "injection"
        }
        if dosageType == "Suspension" || dosageType == "Oral Solution" {
            return "syrup"
        }
        if dosageType.lowercased().contains("drop") {
            return "drop"
        }
        if dosageType.lowercased().contains("inhal") {
            return "inhaler"
        }
        return "tablet"
    }
}
