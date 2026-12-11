
import AppKit

func foregroundHeight(_ path: String, dark: Bool) -> Int {
    guard let data = try? Data(contentsOf: URL(fileURLWithPath: path)),
          let image = NSBitmapImageRep(data: data) else {
        fputs("Cannot read PNG: \(path)\n", stderr); exit(1)
    }
    let w = image.pixelsWide, h = image.pixelsHigh
    func brightness(_ x: Int, _ y: Int) -> CGFloat {
        guard let c = image.colorAt(x: x, y: y)?.usingColorSpace(.deviceRGB) else { return 0.5 }
        return (c.redComponent + c.greenComponent + c.blueComponent) / 3
    }
    let bg = brightness(w * 12 / 100, h * 40 / 100)
    guard dark ? bg < 0.2 : bg > 0.8 else {
        fputs("Unexpected background: \(path)\n", stderr); exit(1)
    }
    var rows: [Int] = []
    for y in stride(from: h * 36 / 100, to: h * 61 / 100, by: 2) {
        var n = 0
        for x in stride(from: w * 12 / 100, to: w * 68 / 100, by: 2) {
            let p = brightness(x, y)
            if dark ? p > 0.8 : p < 0.2 { n += 1 }
        }
        if n >= 4 { rows.append(y) }
    }
    guard let first = rows.first, let last = rows.last, rows.count > 5 else {
        fputs("Expected fixture text not visible in the central screen: \(path)\n", stderr); exit(1)
    }
    return last - first + 2
}

let normal = foregroundHeight(CommandLine.arguments[1], dark: false)
let accessible = foregroundHeight(CommandLine.arguments[2], dark: false)
let normalDark = foregroundHeight(CommandLine.arguments[3], dark: true)
print("Verified fixture foreground heights in pixels: normal light=\(normal), accessibility light=\(accessible), normal dark=\(normalDark)")
guard Double(accessible) > Double(normal) * 1.18, abs(normalDark - normal) <= 8 else {
    fputs("Accessible text growth or light/dark equivalence was not verified\n", stderr); exit(1)
}

