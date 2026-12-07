import Foundation

func getMedicineIconImageText(dosageType: String) -> String {
    if dosageType.lowercased().contains("capsule") {
        return "capsule_1"
    }
    if dosageType.lowercased().contains("injection") {
        return "injection_1"
    }
    if dosageType.lowercased().contains("suspension") || dosageType.lowercased().contains("oral solution") {
        return "syrup_1"
    }
    if dosageType.lowercased().contains("drop") {
        return "drop_1"
    }
    if dosageType.lowercased().contains("inhal") {
        return "inhaler_1"
    }
    return "tablet_1"
}
