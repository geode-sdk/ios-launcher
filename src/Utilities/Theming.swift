import Foundation
import SwiftUI
import UIKit

/*
@interface Theming : NSObject
+ (BOOL)darkModeEnabled;
+ (UIColor*)getDarkColor;
+ (UIColor*)getBackgroundColor;
+ (UIColor*)getAccentColor;
+ (UIColor*)getTextColor:(UIColor*)color;
+ (void)saveAccentColor:(UIColor*)color;
+ (UIColor*)getWhiteColor;
+ (UIColor*)getFooterColor;
@end


*/

enum Theming {
    public static func darkModeEnabled() -> Bool {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            return windowScene.windows.first?.traitCollection.userInterfaceStyle == .dark
        } else {
            return UITraitCollection.current.userInterfaceStyle == .dark
        }
    }
    public static func darkColor() -> Color {
        darkModeEnabled() ? Color(red: 0.15, green: 0.15, blue: 0.15) : Color(red: 0.85, green: 0.85, blue: 0.85)
    }
    public static func backgroundColor() -> Color {
        darkModeEnabled() ? Color(red: 0.07, green: 0.07, blue: 0.09) : Color.white
    }
    public static func whiteColor() -> Color {
        darkModeEnabled() ? Color.white : Color.black
    }
    public static func footerColor() -> Color {
        darkModeEnabled() ? Color(UIColor.lightGray) : Color(UIColor.darkGray)
    }
    public static func accentColor() -> Color {
        if let data = Utils.getPrefs().data(forKey: "accentColor"), let color = try? NSKeyedUnarchiver.unarchivedObject(ofClass: UIColor.self, from: data) {
            return Color(color)
        } else {
            return darkModeEnabled() ? Color(red: 0.70, green: 0.77, blue: 1.00) : Color(red: 0.40, green: 0.55, blue: 1.00)
            // apple loves blue
	        // return Color(UIColor.systemBlue)
        }
    }
    public static func saveAccentColor(color: UIColor) {
        do {
            let data = Utils.getPrefs()
            let colorData = try NSKeyedArchiver.archivedData(withRootObject: color, requiringSecureCoding: true)
            data!.set(colorData, forKey: "accentColor")
        } catch {
            appLog(.info, "Couldn't archive accent color: \(error)")
        }
    }
    public static func textColor(color: Color) -> Color {
        let uiColor = UIColor(color)
        var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0, alpha: CGFloat = 0
        uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
	    let brightness = (0.299 * red) + (0.587 * green) + (0.114 * blue)
        return brightness > 0.5 ? Color.black : Color.white
    }
}
