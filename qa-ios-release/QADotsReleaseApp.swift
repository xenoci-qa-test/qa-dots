
import SwiftUI

@main
struct QADotsReleaseApp: App {
    var body: some Scene {
        WindowGroup {
            let greeting = NSLocalizedString("qa_greeting", comment: "QA fixture")
            ZStack {
                Color(uiColor: .systemBackground).ignoresSafeArea()
                Text(greeting).font(.title).foregroundStyle(.primary)
            }
            .onAppear {
                let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                try? FileManager.default.createDirectory(at: documents, withIntermediateDirectories: true)
                let result = greeting + "\n" + Locale.current.identifier + "\n"
                try? Data(result.utf8).write(to: documents.appendingPathComponent("qa-locale-ready.txt"), options: .atomic)
            }
        }
    }
}

