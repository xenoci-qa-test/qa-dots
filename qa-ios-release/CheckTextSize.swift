
import AppKit
import Vision

func textHeight(_ path: String) throws -> CGFloat {
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    try VNImageRequestHandler(url: URL(fileURLWithPath: path)).perform([request])
    guard let row = request.results?.first(where: {
        $0.topCandidates(1).first?.string.uppercased() == "QA TEXT"
    }) else {
        throw NSError(domain: "QADotsTextNotFound", code: 2, userInfo: nil)
    }
    return row.boundingBox.height
}

let normal = try textHeight(CommandLine.arguments[1])
let accessible = try textHeight(CommandLine.arguments[2])
print("Dynamic Type text height: normal=\(normal) accessible=\(accessible)")
guard accessible > normal * 1.18 else {
    fputs("Expected larger rendered text at an accessibility size\n", stderr)
    exit(1)
}

