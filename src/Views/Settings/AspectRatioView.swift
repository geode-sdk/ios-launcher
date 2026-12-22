import SwiftUI
import UIKit

struct AspectRatioView: View {
    @AppStorage("ASPECT_RATIO_X", store: SwiftUtils.store) private var aspectRatioX: Int = 0
    @AppStorage("ASPECT_RATIO_Y", store: SwiftUtils.store) private var aspectRatioY: Int = 0

    var body: some View {
        Form {
            Section {
                let aspectBinding = Binding<String>(
                    get: {
                        switch (aspectRatioX, aspectRatioY) {
                            case (0,0): return "\(aspectRatioX):\(aspectRatioY)"
                            case (16,9): return "\(aspectRatioX):\(aspectRatioY)"
                            case (4,3): return "\(aspectRatioX):\(aspectRatioY)"
                            case (1,1): return "\(aspectRatioX):\(aspectRatioY)"
                            default: return "custom"
                        }
                    },
                    set: {
                        switch $0 {
                            case "0:0": aspectRatioX = 0; aspectRatioY = 0
                            case "16:9": aspectRatioX = 16; aspectRatioY = 9
                            case "16:10": aspectRatioX = 16; aspectRatioY = 10
                            case "4:3": aspectRatioX = 4; aspectRatioY = 3
                            case "1:1": aspectRatioX = 1; aspectRatioY = 1
                            default: break
                        }
                        if aspectRatioX == 0 && aspectRatioY > 0 { aspectRatioX = 1 }
                        if aspectRatioY == 0 && aspectRatioX > 0 { aspectRatioY = 1 }
                    }
                )
                Picker("Preset", selection: aspectBinding) {
                    Text("Device Native").tag("0:0")
                    Text("16:9").tag("16:9")
                    Text("16:10").tag("16:10")
                    Text("4:3").tag("4:3")
                    Text("1:1").tag("1:1")
                    if aspectBinding.wrappedValue == "custom" {
                        Text("Custom").tag("custom")
                    }
                }
                if aspectRatioX != 0 && aspectRatioY != 0 {
                    Stepper("Width (X): \(aspectRatioX == 0 ? "Native" : String(aspectRatioX))", value: $aspectRatioX, in: 1...100)
                    Stepper("Height (Y): \(aspectRatioY == 0 ? "Native" : String(aspectRatioY))", value: $aspectRatioY, in: 1...100)
                }
            }
            Section {
                let bounds = UIScreen.main.bounds
                let realAspect = max(bounds.width, bounds.height) / min(bounds.width, bounds.height)
                Rectangle()
                    .fill(Theming.accentColor())
                    .aspectRatio(
                        (aspectRatioX == 0 || aspectRatioY == 0) ? realAspect : CGFloat(aspectRatioX) / CGFloat(aspectRatioY), contentMode: ContentMode.fit
                    )
            } header: {
                Text("Preview")
            } footer: {
                Text((aspectRatioX == 0 && aspectRatioY == 0) ? "Current Ratio: Device Native" : "Current Ratio: \(aspectRatioX):\(aspectRatioY)")
            }
        }.navigationTitle("Aspect Ratio").navigationBarTitleDisplayMode(.inline)
    }
}
