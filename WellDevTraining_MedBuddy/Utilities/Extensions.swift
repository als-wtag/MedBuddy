import UIKit

extension UIFont {
    static func PlusJakartaSansExtraLight(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_ExtraLight", size: size) ?? .systemFont(ofSize: size, weight: .ultraLight)
    }
    
    static func PlusJakartaSansLight(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_Light", size: size) ?? .systemFont(ofSize: size, weight: .light)
    }
    
    static func PlusJakartaSansRegular(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular", size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
    
    static func PlusJakartaSansMedium(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_Medium", size: size) ?? .systemFont(ofSize: size, weight: .medium)
    }
    
    static func PlusJakartaSansSemiBold(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_SemiBold", size: size) ?? .systemFont(ofSize: size, weight: .semibold)
    }
    
    static func PlusJakartaSansBold(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_Bold", size: size) ?? .systemFont(ofSize: size, weight: .bold)
    }
    
    static func PlusJakartaSansExtraBold(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_ExtraBold", size: size) ?? .systemFont(ofSize: size, weight: .heavy)
    }
    
    static func InterRegular(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular", size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
    
    static func InterMedium(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular_Medium", size: size) ?? .systemFont(ofSize: size, weight: .medium)
    }
    
    static func InterSemiBold(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular_SemiBold", size: size) ?? .systemFont(ofSize: size, weight: .semibold)
    }
    
    static func InterBold(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular_Bold", size: size) ?? .systemFont(ofSize: size, weight: .bold)
    }
    
    static func InterTightRegular(size: CGFloat) -> UIFont {
        UIFont(name: "InterTight-Regular", size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
}

extension Generic {
    func combinedDescription() -> String {
        let combinedMarkdownStr = """
            \((self.description.drugClass ?? "").count == 0 ? "" : "**Drug Class** \n\(self.description.drugClass ?? "") \n\n")\
            \((self.description.pharmacology ?? "").count == 0 ? "" : "**Pharmacology** \n\(self.description.pharmacology ?? "") \n\n")\
            \((self.description.administration ?? "").count == 0 ? "" : "**Administration** \n\(self.description.administration ?? "") \n\n")\
            \((self.description.interaction ?? "").count == 0 ? "" : "**Interaction** \n\(self.description.interaction ?? "") \n\n")\
            \((self.description.contraindications ?? "").count == 0 ? "" : "**Contraindications** \n\(self.description.contraindications ?? "") \n\n")\
            \((self.description.precautions ?? "").count == 0 ? "" : "**Precautions** \n\(self.description.precautions ?? "") \n\n")\
            \((self.description.overdoseEffects ?? "").count == 0 ? "" : "**Overdose Effects** \n\(self.description.overdoseEffects ?? "") \n\n")\
            \((self.description.storageConditions ?? "").count == 0 ? "" : "**Storage Conditions** \n\(self.description.storageConditions ?? "") \n\n")
            """
        return combinedMarkdownStr
    }
}

extension UIFont {
    static func PlusJakartaSansExtraLight(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_ExtraLight", size: size) ?? .systemFont(ofSize: size, weight: .ultraLight)
    }
    
    static func PlusJakartaSansLight(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_Light", size: size) ?? .systemFont(ofSize: size, weight: .light)
    }
    
    static func PlusJakartaSansRegular(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular", size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
    
    static func PlusJakartaSansMedium(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_Medium", size: size) ?? .systemFont(ofSize: size, weight: .medium)
    }
    
    static func PlusJakartaSansSemiBold(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_SemiBold", size: size) ?? .systemFont(ofSize: size, weight: .semibold)
    }
    
    static func PlusJakartaSansBold(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_Bold", size: size) ?? .systemFont(ofSize: size, weight: .bold)
    }
    
    static func PlusJakartaSansExtraBold(size: CGFloat) -> UIFont {
        UIFont(name: "PlusJakartaSans-Regular_ExtraBold", size: size) ?? .systemFont(ofSize: size, weight: .heavy)
    }
    
    static func InterRegular(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular", size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
    
    static func InterMedium(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular_Medium", size: size) ?? .systemFont(ofSize: size, weight: .medium)
    }
    
    static func InterSemiBold(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular_SemiBold", size: size) ?? .systemFont(ofSize: size, weight: .semibold)
    }
    
    static func InterBold(size: CGFloat) -> UIFont {
        UIFont(name: "Inter-Regular_Bold", size: size) ?? .systemFont(ofSize: size, weight: .bold)
    }
    
    static func InterTightRegular(size: CGFloat) -> UIFont {
        UIFont(name: "InterTight-Regular", size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
}

extension Generic {
    func combinedDescription() -> String {
        let combinedMarkdownStr = """
            \((self.description.drugClass ?? "").count == 0 ? "" : "**Drug Class** \n\(self.description.drugClass ?? "") \n\n")\
            \((self.description.pharmacology ?? "").count == 0 ? "" : "**Pharmacology** \n\(self.description.pharmacology ?? "") \n\n")\
            \((self.description.administration ?? "").count == 0 ? "" : "**Administration** \n\(self.description.administration ?? "") \n\n")\
            \((self.description.interaction ?? "").count == 0 ? "" : "**Interaction** \n\(self.description.interaction ?? "") \n\n")\
            \((self.description.contraindications ?? "").count == 0 ? "" : "**Contraindications** \n\(self.description.contraindications ?? "") \n\n")\
            \((self.description.precautions ?? "").count == 0 ? "" : "**Precautions** \n\(self.description.precautions ?? "") \n\n")\
            \((self.description.overdoseEffects ?? "").count == 0 ? "" : "**Overdose Effects** \n\(self.description.overdoseEffects ?? "") \n\n")\
            \((self.description.storageConditions ?? "").count == 0 ? "" : "**Storage Conditions** \n\(self.description.storageConditions ?? "") \n\n")
            """
        return combinedMarkdownStr
    }
}
