
import AppKit
import SwiftUI

@main
struct QAMacApp: App {
    var body: some Scene {
        WindowGroup("XenoBox QA Window") {
            Text("macOS SwiftUI window")
                .padding()
                .frame(minWidth: 280, minHeight: 140)
                .task { @MainActor in
                    let args = CommandLine.arguments
                    guard args.count == 2 else { return }
                    NSApp.setActivationPolicy(.regular)
                    NSApp.activate(ignoringOtherApps: true)
                    for _ in 0..<30 {
                        if let window = NSApp.windows.first(where: {
                            $0.isVisible && $0.title == "XenoBox QA Window"
                        }) {
                            let value = "window-visible \(Int(window.frame.width))x\(Int(window.frame.height))\n"
                            try? Data(value.utf8).write(to: URL(fileURLWithPath: args[1]), options: .atomic)
                            return
                        }
                        try? await Task.sleep(nanoseconds: 300_000_000)
                    }
                }
        }
    }
}

