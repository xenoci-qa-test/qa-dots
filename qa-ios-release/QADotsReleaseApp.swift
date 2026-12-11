
import SwiftUI

@main
struct QADotsReleaseApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                Color(uiColor: .systemBackground).ignoresSafeArea()
                Text("QA TEXT").font(.title).foregroundStyle(.primary)
            }
            .onAppear {
                let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                try? FileManager.default.createDirectory(at: documents, withIntermediateDirectories: true)
                try? Data("QA TEXT".utf8).write(to: documents.appendingPathComponent("qa-render-ready.txt"), options: .atomic)
            }
        }
    }
}

