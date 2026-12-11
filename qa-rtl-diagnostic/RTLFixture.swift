
import SwiftUI

struct Positions: PreferenceKey {
    static var defaultValue: [String: CGFloat] = [:]
    static func reduce(value: inout [String: CGFloat], nextValue: () -> [String: CGFloat]) {
        value.merge(nextValue(), uniquingKeysWith: { _, new in new })
    }
}

struct RTLSample: View {
    @Environment(\.layoutDirection) private var direction

    func block(_ name: String, color: Color) -> some View {
        RoundedRectangle(cornerRadius: 14)
            .fill(color)
            .frame(width: 90, height: 90)
            .background(GeometryReader { geometry in
                Color.clear.preference(key: Positions.self, value: [name: geometry.frame(in: .global).midX])
            })
    }

    var body: some View {
        VStack(spacing: 24) {
            Text(NSLocalizedString("qa.title", comment: "")).font(.largeTitle)
            HStack(spacing: 60) {
                block("red", color: .red)
                block("blue", color: .blue)
            }
        }
        .onPreferenceChange(Positions.self) { positions in
            guard let red = positions["red"], let blue = positions["blue"], red != blue else { return }
            let mode = direction == .rightToLeft ? "rtl" : "ltr"
            let title = NSLocalizedString("qa.title", comment: "")
            guard let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return }
            try? "\(mode)\n\(red)\n\(blue)\n\(title)\n".write(to: docs.appendingPathComponent("qa-rtl.txt"), atomically: true, encoding: .utf8)
        }
    }
}

@main
struct QADotsReleaseApp: App {
    var body: some Scene { WindowGroup { RTLSample() } }
}

