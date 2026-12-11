
import SwiftUI

@main
struct QADotsReleaseApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                Color(uiColor: .systemBackground).ignoresSafeArea()
                Text("QA TEXT")
                    .font(.title)
                    .foregroundStyle(.primary)
            }
        }
    }
}

