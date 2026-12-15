import Foundation

func getMedicineIconImageText(dosageType: String) -> String {
    if dosageType.lowercased().contains("capsule") {
        return "capsuleJar"
    }
    if dosageType.lowercased().contains("injection") {
        return "injection"
    }
    if dosageType.lowercased().contains("suspension") || dosageType.lowercased().contains("oral solution") {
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
