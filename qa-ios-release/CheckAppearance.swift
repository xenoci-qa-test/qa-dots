
import AppKit

func sample(_ path: String) -> (Int, Int, CGFloat) {
    let data = try! Data(contentsOf: URL(fileURLWithPath: path))
    let image = NSBitmapImageRep(data: data)!
    let pixel = image.colorAt(x: image.pixelsWide / 5, y: image.pixelsHigh / 2)!
        .usingColorSpace(.deviceRGB)!
    let luminance = 0.2126 * pixel.redComponent + 0.7152 * pixel.greenComponent + 0.0722 * pixel.blueComponent
    return (image.pixelsWide, image.pixelsHigh, luminance)
}

let light = sample(CommandLine.arguments[1])
let dark = sample(CommandLine.arguments[2])
print("light=\(light), dark=\(dark)")
guard light.0 == dark.0, light.1 == dark.1, light.2 - dark.2 > 0.4 else {
    fputs("Different appearance not verified at the expected background pixel\n", stderr)
    exit(1)
}

