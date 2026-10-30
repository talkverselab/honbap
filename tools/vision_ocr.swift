// 애플 Vision(VNRecognizeTextRequest)으로 이미지의 글자를 읽어 JSON 으로 출력. M4 에서 사업자등록증 판독용.
//   빌드(M4): swiftc -O -framework Vision -framework AppKit tools/vision_ocr.swift -o bin/vision-ocr
//   실행:     bin/vision-ocr <이미지 경로> [--fast]
//   출력:     {"lines":[{"text":"…","conf":0.98,"x":0.1,"y":0.8,"w":0.3,"h":0.02}], "width":…, "height":…}
// y 는 위가 0(Vision 은 아래가 0 이라 뒤집음). 정확도 우선(.accurate), 한국어+영어, 언어 보정 켬.
import Foundation
import Vision
import AppKit

let args = CommandLine.arguments
guard args.count >= 2 else {
    FileHandle.standardError.write("usage: vision-ocr <image> [--fast]\n".data(using: .utf8)!)
    exit(2)
}
let path = args[1]
let fast = args.contains("--fast")
guard let img = NSImage(contentsOfFile: path), let cg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
    FileHandle.standardError.write("cannot read image: \(path)\n".data(using: .utf8)!)
    exit(1)
}

var out: [[String: Any]] = []
let req = VNRecognizeTextRequest { request, error in
    guard let obs = request.results as? [VNRecognizedTextObservation] else { return }
    for o in obs {
        guard let top = o.topCandidates(1).first else { continue }
        let b = o.boundingBox
        out.append(["text": top.string, "conf": Double(top.confidence),
                    "x": Double(b.minX), "y": Double(1 - b.maxY), "w": Double(b.width), "h": Double(b.height)])
    }
}
req.recognitionLevel = fast ? .fast : .accurate
req.recognitionLanguages = ["ko-KR", "en-US"]
req.usesLanguageCorrection = true
if #available(macOS 13.0, *) { req.revision = VNRecognizeTextRequestRevision3 }

let handler = VNImageRequestHandler(cgImage: cg, options: [:])
do {
    try handler.perform([req])
} catch {
    FileHandle.standardError.write("vision failed: \(error)\n".data(using: .utf8)!)
    exit(1)
}
// 위→아래, 왼→오른 순으로
out.sort { (a, b) in
    let ay = a["y"] as! Double, by = b["y"] as! Double
    if abs(ay - by) > 0.012 { return ay < by }
    return (a["x"] as! Double) < (b["x"] as! Double)
}
let result: [String: Any] = ["lines": out, "width": cg.width, "height": cg.height, "level": fast ? "fast" : "accurate"]
let data = try! JSONSerialization.data(withJSONObject: result, options: [])
FileHandle.standardOutput.write(data)
FileHandle.standardOutput.write("\n".data(using: .utf8)!)
