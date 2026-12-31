import Foundation

class IconsProvider {
    static func getMedicineIconImageText(dosageType: String?) -> String {
        guard let dosageType else {
            return Constants.Images.tablet
        }
        if dosageType == "Capsule" {
            return Constants.Images.capsuleJar
        }
        if dosageType == "Injection" {
            return Constants.Images.injection
        }
        if dosageType == "Suspension" || dosageType == "Oral Solution" {
            return Constants.Images.syrup
        }
        if dosageType.lowercased().contains("drop") {
            return Constants.Images.drop
        }
        if dosageType.lowercased().contains("inhal") {
            return Constants.Images.inhaler
        }
        return Constants.Images.tablet
    }
}
