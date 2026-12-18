// [General]
//// Accent Color - DONE
//// Reset Accent Color - DONE
//// Theme - NOT IMPLEMENTED
//// Change Icon - NOT DONE
//// Open File Manager - DONE
//// Enable Automatic Updates - DONE
//// Check for Updates - NOT IMPLEMENTED
/// Current loader version: DONE

// [Gameplay]
//// Launch in Safe Mode - NOT IMPLEMENTED
//// Automatically Launch - DONE
//// Fix Screen Rotation - DONE
//// Aspect Ratio - DONE
/// FOOTER - DONE

// [JIT]
//// UNSURE

// [JIT-Less]
//// NOT DONE

// [Enterprise]
//// NOT DONE

// [Advanced]
//// Manual reopen with JIT
//// Use Nightly Loader Release
//// Don't Show JIT Warning
//// Platform Console
//// View Last - DONE
//// Open Crashlogs
//// Force Update
//// Delete and Redownload Geode
//// Download Latest Resources

// [About]
//// UNSURE (dev mode implemented!)

// [Credits]
//// DONE

// [Dev]
//// NOT DONE

import Foundation
import SwiftUI
import UIKit

//enum JITEnablers: Int, 
enum AspectRatios: String, CaseIterable, Identifiable {
    case al, d
    var id: Self { self }
    var label: String { self.rawValue.capitalized }
}

enum Theme: Int, CaseIterable, Identifiable {
    case system = 0
    case light = 1
    case dark = 2
    var id: Int { rawValue }
    
    var title: String {
        switch self {
        case .system: return "general.theme.system".loc
        case .light: return "general.theme.light".loc
        case .dark: return "general.theme.dark".loc
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return ColorScheme.light
        case .dark: return ColorScheme.dark
        }
    }
}

private struct Credits: Identifiable {
    let name: String;
    let url: String;
    var id: String { name }
}

struct SettingsView: View {
    @State private var color: Color// = Color(uiColor: Utils.getAccentColor())
    @State private var showDevWarn = false

    // @Environment(\.dismiss) private var dismiss // supposedly only for ios 15, nice, anyway thanks to https://stackoverflow.com/questions/72550181/ios-swiftui-navigationview-navigationlink-close-view-with-custom-button
    @Environment(\.presentationMode) var presentationMode

    // General
    @AppStorage("UPDATE_AUTOMATICALLY", store: SwiftUtils.store) private var autoUpdate = false
    @AppStorage("CURRENT_THEME", store: SwiftUtils.store) private var themeIndex: Theme = Theme.system

    // Gameplay
    @AppStorage("LOAD_AUTOMATICALLY", store: SwiftUtils.store) private var loadAutomatically = false
    @AppStorage("FIX_ROTATION", store: SwiftUtils.store) private var fixRotation = false
    @AppStorage("ASPECT_RATIO_X", store: SwiftUtils.store) private var aspectRatioX: Int = 0
    @AppStorage("ASPECT_RATIO_Y", store: SwiftUtils.store) private var aspectRatioY: Int = 0
    @AppStorage("USE_MAX_FPS", store: SwiftUtils.store) private var useMaxFPS = false

    // JIT
    @AppStorage("JIT_ENABLER", store: SwiftUtils.store) private var jitEnabler = 0
    @AppStorage("SideJITServerAddr", store: SwiftUtils.store) private var sideJITServerAddr = "http://[fd00::]:9172"
    @AppStorage("JITDeviceUDID", store: SwiftUtils.store) private var deviceUDID = ""

    // Advanced
    @AppStorage("DEVELOPER_MODE", store: SwiftUtils.store) private var devMode = false
    @AppStorage("MANUAL_REOPEN", store: SwiftUtils.store) private var manualReopen = false
    @AppStorage("USE_NIGHTLY", store: SwiftUtils.store) private var nightly = false
    @AppStorage("DONT_WARN_JIT", store: SwiftUtils.store) private var dontWarnJIT = false
    @AppStorage("PLATFORM_CONSOLE", store: SwiftUtils.store) private var platformConsole = false
    @AppStorage("ROTATE_PLATFORM_CONSOLE", store: SwiftUtils.store) private var rotatePlatformConsole = false

    @AppStorage("ENTERPRISE_MODE", store: SwiftUtils.store) private var enterpriseMode = false
    @AppStorage("FORCE_CERT_JIT", store: SwiftUtils.store) private var forceCertJIT = false
    @AppStorage("JITLESS", store: SwiftUtils.store) private var jitless = false

    // Credits
    private let creditsArray = [
        Credits(name: "rooot", url: "https://github.com/RoootTheFox"),
        Credits(name: "dankmeme01", url: "https://github.com/dankmeme01"),
        Credits(name: "Firee", url: "https://github.com/FireMario211"),
        Credits(name: "ninXout", url: "https://github.com/ninXout"),
        Credits(name: "alk", url: "https://github.com/altalk23"),
        Credits(name: "Duy Tran Khanh", url: "https://github.com/khanhduytran0"),
        Credits(name: "camila314", url: "https://github.com/camila314"),
        Credits(name: "TheSillyDoggo", url: "https://github.com/TheSillyDoggo"),
        Credits(name: "Nathan", url: "https://github.com/verygenericname"),
        Credits(name: "LimeGradient", url: "https://github.com/LimeGradient"),
        Credits(name: "km7dev", url: "https://github.com/Kingminer7"),
        Credits(name: "Anh", url: "https://github.com/AnhNguyenlost13"),
        Credits(name: "pengubow", url: "https://github.com/pengubow"),
        Credits(name: "August (coopeeo)", url: "https://github.com/coopeeo")
    ]

    init() { // , 
        self._color = State(initialValue: Theming.accentColor())
    }

    // TODO: Replace Manual Reopen with JIT to be in the JIT Enabler
    func getJITEnablerOptions() -> [(text: String, tag: Int)] {
        if NSClassFromString("LCSharedUtils") != nil {
            return [("jit.jit-enabler.default".loc, 0), ("jit.jit-enabler.livecontainer".loc, 6), ("jit.jit-enabler.custom".loc, 7)]
        }
        var arr: [(String, Int)] = [("jit.jit-enabler.default".loc, 0)]
        let tsPath = "\(Bundle.main.bundlePath)/../_TrollStore"
        if access(tsPath, F_OK) == 0 {
            arr.append(("jit.jit-enabler.trollstore".loc, 1))
        }
        arr.append(("jit.jit-enabler.stikjit".loc, 2))
        if #available(iOS 26.0, *) {} else {
            arr.append(("jit.jit-enabler.jitstreamereb".loc, 3))
            arr.append(("jit.jit-enabler.sidejit".loc, 4))
            arr.append(("jit.jit-enabler.sidestore".loc, 5))
        }
        arr.append(("jit.jit-enabler.custom".loc, 7))
        return arr
    }

    func getJITEnablerFooter() -> String {
        if NSClassFromString("LCSharedUtils") != nil {
            return "jit.footer.livecontainer".loc
        }
        switch jitEnabler {
        case 1: // TrollStore
            return "jit.footer.trollstore".loc;
        case 2: // StikJIT
            return "jit.footer.stikjit".loc;
        case 3: // JITStreamer-EB
            return "jit.footer.jitstreamereb".loc;
        case 4: // SideJITServer
            return "jit.footer.sidejit".loc;
        case 5: // SideStore
            return "jit.footer.sidestore".loc;
        case 6: // LiveContainer
            return "jit.footer.livecontainer".loc;
        default: // Default
            return "jit.footer.default".loc;
        }
    }

    var body: some View {
        NavigationView {
            Form {
                Section {
                    ColorPicker(
                        "general.accent-color".loc,
                        selection: $color,
                        supportsOpacity: false
                    ).onChange(of: color) { value in Theming.saveAccentColor(color: UIColor(value)) }
                    Button {
                        SwiftUtils.store.removeObject(forKey: "accentColor")
                        self.color = Theming.accentColor()
                    } label: {
                        Text("general.reset-accent-color".loc).foregroundColor(self.color)
                    }
                    HStack {
                        Text("general.theme".loc)
                        Picker("general.theme".loc, selection: $themeIndex) {
                            ForEach(Theme.allCases) { theme in 
                                Text(theme.title).tag(theme)
                            }
                        }
                        .pickerStyle(.segmented)
                        //.onChange(of: themeIndex) { value in applyTheme(value) }
                    }
                    // [Change Icon]
                    Button {
                        let openURL: String = !SwiftUtils.isSandboxed() ?
                            "filza://\(SwiftUtils.gdDocPath + "/Documents")" :
                            "shareddocuments://\(SwiftUtils.dataPath.path)"
                        UIApplication.shared.open(URL(string:openURL)!)
                    } label: {
                        Text("general.open-fm".loc).foregroundColor(self.color)
                    }
                    Toggle("general.enable-updates".loc, isOn: $autoUpdate)
                    Button {
                        
                    } label: {
                        Text("general.check-updates".loc).foregroundColor(self.color)
                    }
                } header: {
                    Text("General")
                } footer: {
                    Text(verbatim: String(format: "general.footer".loc, SwiftUtils.getGeodeVersion()))
                }
                Section {
                    Button {

                    } label: {
                        Text("gameplay.safe-mode".loc).foregroundColor(self.color)
                    }
                    Toggle("gameplay.auto-launch".loc, isOn: $loadAutomatically).disabled(enterpriseMode)
                    Toggle("gameplay.fix-rotation".loc, isOn: $fixRotation)

                    NavigationLink(destination: AspectRatioView()) {
                        HStack {
                            Text("Aspect Ratio")
                            Spacer()
                            Text((aspectRatioX == 0 && aspectRatioY == 0) ? "Device Native" : "\(aspectRatioX):\(aspectRatioY)").foregroundColor(.secondary)
                        }
                    }
                } header: {
                    Text("Gameplay") 
                } footer: {
                    Text(verbatim: "gameplay.footer".loc)
                }
                if SwiftUtils.isSandboxed() && !jitless && SwiftUtils.isDevCert() {
                    Section {
                        let opts = getJITEnablerOptions()
                        Picker("jit.jit-enabler".loc, selection: $jitEnabler) {
                            ForEach(opts, id: \.tag) { opt in Text(opt.text).tag(opt.tag) }
                        }
                        .disabled(NSClassFromString("LCSharedUtils") != nil)
                        if jitEnabler == 4 || jitEnabler == 3 || jitEnabler == 7 {
                            HStack {
                                Text("jit.jit-server".loc)
                                Spacer()
                                TextField((jitEnabler == 4) ? "http://x.x.x.x:8080" : "http://[fd00::]:9172", text: $sideJITServerAddr)
                                    .autocapitalization(.none)
                                    .disableAutocorrection(true)
                                    .keyboardType(.URL)
                                    .multilineTextAlignment(.trailing)
                            }
                            if jitEnabler == 4 {
                                HStack {
                                    Text("jit.jit-udid".loc)
                                    Spacer()
                                    TextField("00008020-008D4548007B4F26", text: $deviceUDID)
                                        .autocapitalization(.none)
                                        .disableAutocorrection(true)
                                        .multilineTextAlignment(.trailing)
                                }
                            }
                        }
                    } header: {
                        Text("JIT")
                    } footer: {
                        Text(getJITEnablerFooter())
                    }
                }
                Section(header: Text("advanced".loc)) {
                    Toggle(
                        "advanced.manual-reopen-jit".loc,
                        isOn: $manualReopen
                    ).disabled(!SwiftUtils.isSandboxed() || forceCertJIT || jitless || !SwiftUtils.isDevCert())
                    Toggle("advanced.use-nightly".loc, isOn: $nightly)
                    Toggle("advanced.warn-launcher-jit".loc, isOn: $dontWarnJIT)
                    Toggle("Platform Console".loc, isOn: $platformConsole).disabled(!SwiftUtils.isSandboxed() || !SwiftUtils.isDevCert())
                    if platformConsole {
                        Toggle("Rotate Platform Console".loc, isOn: $rotatePlatformConsole)
                    }
                    NavigationLink(destination: LogsView(SwiftUtils.docPath.appendingPathComponent("app.log"))) {
                        Text("advanced.view-app-logs".loc)
                    }
                    NavigationLink(destination: LogsView(SwiftUtils.pathToMostRecentLog(inDirectory: "\(SwiftUtils.containerDocPath)/game/geode/logs/"))) {
                        Text("advanced.view-recent-logs".loc)
                    }
                    NavigationLink(destination: LogsView(SwiftUtils.pathToMostRecentLog(inDirectory: "\(SwiftUtils.containerDocPath)/game/geode/crashlogs/"))) {
                        Text("advanced.view-recent-crash".loc)
                    }
                    Button {
                        let openURL: String = !SwiftUtils.isSandboxed() ?
                            "filza://\(SwiftUtils.gdDocPath + "/Documents/game/geode/crashlogs")" :
                            "shareddocuments://\(SwiftUtils.dataPath.path + "/game/geode/crashlogs")"
                        UIApplication.shared.open(URL(string:openURL)!)
                    } label: {
                        Text("Open Crashlogs Folder".loc).foregroundColor(self.color)
                    }
                    Button {
                        // UIAlertController* alert = [UIAlertController alertControllerWithTitle:@"Warning" message:@"Are you sure you want to mark Geode as wanting a GD update?\nThis will force Geode to think that Geode needs to update Geometry Dash to the latest version. You shouldn't do this unless geode is marking Geometry Dash as outdated.".loc preferredStyle:UIAlertControllerStyleAlert];
                        // UIAlertAction* okAction = [UIAlertAction actionWithTitle:@"Yes I do" style:UIAlertActionStyleDestructive handler:^(UIAlertAction* _Nonnull action) {
                        //     [Utils showNotice:self title:@"launcher.notice.gd-update".loc];
                        //     [[Utils getPrefs] setBool:YES forKey:@"GDNeedsUpdate"];
                        // }];
                        // UIAlertAction* cancelAction = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil];
                        // [alert addAction:okAction];
                        // [alert addAction:cancelAction];
                        // [self presentViewController:alert animated:YES completion:nil];

                        //TODO: logic
                    } label: {
                        Text("Force Update".loc).foregroundColor(self.color)
                    }.disabled(!SwiftUtils.isSandboxed())

                    /*Button {
                        //TODO: logic
                    } label: {
                        Text("Delete and Redownload Geode".loc).foregroundColor(self.color)
                    }.disabled((!jitless && !forceCertJIT) || (!SwiftUtils.isSandboxed() || !SwiftUtils.isDevCert()))
                    Button {
                        //TODO: logic
                    } label: {
                        Text("Download Latest Resources".loc).foregroundColor(self.color)
                    }.disabled(!SwiftUtils.isSandboxed() || !SwiftUtils.isDevCert())*/
                }
                Section(header: Text("about".loc)) {
                    HStack {
                        Text("about.launcher".loc).onLongPressGesture {
                            if !devMode {
                                showDevWarn = true
                            }
                        }
                        Spacer()
                        if let bundleVer = Bundle.main.infoDictionary?["CFBundleVersion"] as? String {
                            Text("v\(bundleVer)").foregroundColor(.secondary)
                        } else {
                            Text("Unknown").foregroundColor(.secondary)
                        }
                    }
                    HStack {
                        Text("about.build".loc)
                        Spacer()
                        Text(("" == "__COMMIT_HASH__" ? "" : "Local")).foregroundColor(.secondary)
                        // [g_commitHash isEqualToString:@"__COMMIT_HASH__"] ? @"Local" : g_commitHash;
                    }
                    HStack {
                        Text("about.geode".loc)
                        Spacer()
                        Text(SwiftUtils.getGeodeVersion()).foregroundColor(.secondary)
                    }
                    HStack {
                        Text("about.geometry-dash".loc)
                        Spacer()
                        let infoPlistPath = (!SwiftUtils.isSandboxed()) ? "\(SwiftUtils.gdBundlePath)/GeometryJump.app/Info.plist" : "\(SwiftUtils.bundlePath.appendingPathComponent(SwiftUtils.gdBundleName).path)/Info.plist"
                        let infoDictionary = NSDictionary(contentsOfFile: infoPlistPath)
                        if let shortVerString = infoDictionary?["CFBundleShortVersionString"] as? String {
                            Text("v\(shortVerString)").foregroundColor(.secondary)
                        } else {
                            Text("Unknown").foregroundColor(.secondary)
                        }
                    }
                    HStack {
                        Text("about.device".loc)
                        Spacer()
                        let device = UIDevice.current
                        Text("\(device.systemName) \(device.systemVersion) (\(device.model) \(SwiftUtils.archName))").foregroundColor(.secondary)
                    }
                }
                Section() {
                    ForEach(creditsArray) { info in
                        // dumb hack, but i have to do this to indicate that its a link otherwise it'll be a UI inconsistency
                        Link(destination: URL(string: info.url)!) {
                            HStack {
                                Text(info.name).foregroundColor(color)
                                Spacer()
                                Image(systemName: "chevron.right").font(Font.system(size: 12, weight: .semibold)).foregroundColor(.secondary)
                            }
                        }
                    }
                } header: {
                    Text("credits".loc)
                } footer: {
                    Text(verbatim: "credits.footer".loc)
                }
            }
            .navigationTitle("Settings").toolbar {
                // this took a while to do and its not even accurate to the original objc version
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        presentationMode.wrappedValue.dismiss()
                    } label: {
                        ZStack {
                            Circle().fill(Theming.darkColor())
                            // Image(systemName: "xmark.circle.fill").font(Font.system(size: 24)).foregroundColor(Theming.darkColor())
                            Image(systemName: "xmark").font(Font.system(size: 12, weight: .bold)).foregroundColor(Theming.footerColor())
                        }.frame(width: 32, height: 32)
                    }.opacity(70)
                }
            }
            .alert(isPresented: $showDevWarn) {
                Alert(
                    title: Text("developer.warning.title".loc),
                    message: Text("developer.warning.msg".loc),
                    primaryButton: .default(Text("common.yes".loc)) {
                        devMode = true
                    },
                    secondaryButton: .cancel(Text("common.no".loc))
                )
                ///dismissButton: .default(Text("OK"))
            }
        }.navigationViewStyle(.stack).preferredColorScheme(themeIndex.colorScheme) // this literally makes no sense why this isnt default but ok
    }
}

// https://tarikdahic.com/posts/display-swiftui-views-from-objective-c-codebase
@objc(SwiftVCFactory)
final class SwiftVCFactory: NSObject {
    @objc static func create() -> UIViewController {
        UIHostingController(rootView: SettingsView())
    }
}
