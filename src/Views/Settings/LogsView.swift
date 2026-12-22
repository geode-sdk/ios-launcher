import SwiftUI
import UIKit

struct LogsView: View {
    let fileURL: URL

    @AppStorage("LAUNCH_COUNT", store: SwiftUtils.store) private var launchCount: Int = 0
    
    @State private var content: String = ""
    @State private var errorShow = false
    @State private var shareShow = false

    init(_ fileURL: URL) {
        self.fileURL = fileURL
    }
    var body: some View {
        LogsTextView(text: content)
            .ignoresSafeArea(edges: .bottom)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        guard !content.isEmpty else {
                            errorShow = true
                            return
                        }
                        shareShow = true
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
            .onAppear() {
                onAppear()
            }
            .sheet(isPresented: $shareShow) {
                ActivityViewController(items: [fileURL])
            }
            .alert(isPresented: $errorShow) {
                Alert(title: Text("common.error".loc), message: Text("logs.share-error".loc))
                ///dismissButton: .default(Text("OK"))
            }.navigationTitle(fileURL.lastPathComponent).navigationBarTitleDisplayMode(.inline)
    }
    func onAppear() {
        let fileName = fileURL.lastPathComponent
        do {
            let contents = try String(contentsOf: fileURL, encoding: .utf8)
            if fileName == "app.log" {
                self.content = "(Clearing in \(5 - launchCount % 5) launches)\n============================\n\(contents)"
            } else {
                self.content = contents
            }
        } catch {
            content = String(format: "logs.error".loc, fileName)
        }
    }
}

struct LogsTextView: UIViewRepresentable {
    let text: String
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.font = .systemFont(ofSize: 12, weight: .regular)
        textView.alwaysBounceVertical = true
        textView.textContainerInset = .zero
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.isEditable = false
        textView.isSelectable = true
        //textView.autoresizingMask = .flexibleHeight | .flexibleWidth
        //textView.textContainerInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        return textView
    }
    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
    }
}
