
import AppKit
let raw = try Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
guard let img = NSBitmapImageRep(data: raw) else { exit(1) }
func brightness(_ x: Double, _ y: Double) -> CGFloat {
    guard let c = img.colorAt(x: Int(Double(img.pixelsWide) * x), y: Int(Double(img.pixelsHigh) * y))?.usingColorSpace(.deviceRGB) else { return 0 }
    return (c.redComponent + c.greenComponent + c.blueComponent) / 3
}
let top = brightness(0.25, 0.10)
let bottom = brightness(0.25, 0.90)
print("Fixture background near top=\(top), bottom=\(bottom), dimensions=\(img.pixelsWide)x\(img.pixelsHigh)")
guard top > 0.8, bottom > 0.8 else {
    fputs("Black bars remain at one or both sampling points\n", stderr)
    exit(1)
}

