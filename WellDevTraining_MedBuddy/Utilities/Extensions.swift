import UIKit

extension UIColor {
    convenience init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }

        let length = hexSanitized.count
        let r, g, b, a: CGFloat

        if length == 6 {
            r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
            g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
            b = CGFloat(rgb & 0x0000FF) / 255.0
            a = 1.0
        } else if length == 8 {
            r = CGFloat((rgb & 0xFF000000) >> 24) / 255.0
            g = CGFloat((rgb & 0x00FF0000) >> 16) / 255.0
            b = CGFloat((rgb & 0x0000FF00) >> 8) / 255.0
            a = CGFloat(rgb & 0x000000FF) / 255.0
        } else {
            return nil
        }

        self.init(red: r, green: g, blue: b, alpha: a)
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
