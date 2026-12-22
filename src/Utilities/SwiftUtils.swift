import Foundation
import SwiftUI
import UIKit

// basically ported over so I dont have to deal with some issues

extension String: Error {}
extension String: LocalizedError {
    public var errorDescription: String? { return self }
        
    private static var enBundle : Bundle? = {
        let language = "en"
        let path = Bundle.main.path(forResource:language, ofType: "lproj")
        let bundle = Bundle(path: path!)
        return bundle
    }()
    
    var loc: String {
        let message = NSLocalizedString(self, comment: "")
        if message != self {
            return message
        }

        if let forcedString = String.enBundle?.localizedString(forKey: self, value: nil, table: nil){
            return forcedString
        } else {
            return self
        }
    }
    
    func localizeWithFormat(_ arguments: CVarArg...) -> String{
        String.localizedStringWithFormat(self.loc, arguments)
    }
    
    func sanitizeNonACSII() -> String  {
        filter { $0.isASCII }
    }
}

enum SwiftUtils {
    public static let store: UserDefaults = {
        if !SwiftUtils.isSandboxed() {
            // fix for no sandbox because apparently it changes the pref location
            let libPath = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask).last!
            return UserDefaults(suiteName: libPath.appendingPathComponent("Preferences/com.geode.launcher.plist").path)!
        } else {
            return UserDefaults.standard
        }
    }()
    public static let bundlePath: URL = {
        return LCPath.bundlePath()
    }()
    public static let docPath: URL = {
        return LCPath.docPath()
    }()
    public static let dataPath: URL = {
        return LCPath.dataPath()
    }()
    public static let containerDocPath: String = {
        return String(Utils.docPath())
    }()
    public static let gdBundlePath: String = {
        return String(Utils.getGDBundlePath())
    }()
    public static let gdDocPath: String = {
        return String(Utils.getGDDocPath())
    }()
    public static let gdBundleName: String = {
        return String(Utils.gdBundleName())
    }()
    public static let archName: String = {
        return String(Utils.archName())
    }()

    public static func isSandboxed() -> Bool {
        return Utils.isSandboxed()
    }
    public static func isDevCert() -> Bool {
        return Utils.isDevCert()
    }
    public static func getGeodeVersion() -> String {
        return String(Utils.getGeodeVersion())
    }
    public static func pathToMostRecentLog(inDirectory: String) -> URL {
        return Utils.pathToMostRecentLog(inDirectory: inDirectory)
    }
    /*public static func pathToMostRecentLogInDirectory(String) -> URL {
        
        //[Utils pathToMostRecentLogInDirectory:[[Utils docPath] stringByAppendingString:@"game/geode/logs/"]];
    }*/
}

struct ActivityViewController: UIViewControllerRepresentable {
    let items: [Any]
    let activities: [UIActivity]? = nil

    func makeUIViewController(context: Context) -> UIActivityViewController {
        return UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
