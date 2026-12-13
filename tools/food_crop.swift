// 음식 사진에서 음식(그릇)만 남기고 흰 바탕 정사각형으로 만든다 — 그림 생성 참고 사진용.
// 빌드: swiftc -O -framework Vision -framework AppKit -framework CoreImage tools/food_crop.swift -o bin/food-crop
// 사용: bin/food-crop <입력> <출력.jpg> [크기=1024]
// 방법: ① 애플 비전 전경 분리(가장 큰 덩어리만) → 흰 바탕  ② 실패하면 주목 영역으로 자르기만  ③ 그것도 없으면 가운데 정사각형
// 출력 첫 줄에 쓴 방법(mask|mask-check = 큰 덩어리가 둘 이상이라 확인 필요|saliency|center)과 음식이 차지한 비율을 적는다.
import Foundation
import Vision
import AppKit
import CoreImage

let a = CommandLine.arguments
guard a.count >= 3 else { FileHandle.standardError.write("usage: food-crop in out [size]\n".data(using: .utf8)!); exit(2) }
let size = a.count > 3 ? CGFloat(Int(a[3]) ?? 1024) : 1024
guard let src = CIImage(contentsOf: URL(fileURLWithPath: a[1]), options: [.applyOrientationProperty: true]) else {
  FileHandle.standardError.write("cannot read\n".data(using: .utf8)!); exit(1)
}
let ctx = CIContext()
let full = src.extent
let handler = VNImageRequestHandler(ciImage: src, options: [:])

func square(_ r: CGRect, pad: CGFloat) -> CGRect {
  let s = max(r.width, r.height) * (1 + pad)
  return CGRect(x: r.midX - s / 2, y: r.midY - s / 2, width: s, height: s)
}
func save(_ img: CIImage, _ box: CGRect, _ how: String, _ share: CGFloat) {
  let white = CIImage(color: .white).cropped(to: box)
  let out = img.composited(over: white).cropped(to: box)
    .transformed(by: CGAffineTransform(translationX: -box.minX, y: -box.minY))
    .transformed(by: CGAffineTransform(scaleX: size / box.width, y: size / box.height))
  guard let cg = ctx.createCGImage(out, from: CGRect(x: 0, y: 0, width: size, height: size)) else { exit(1) }
  let rep = NSBitmapImageRep(cgImage: cg)
  try! rep.representation(using: .jpeg, properties: [.compressionFactor: 0.9])!.write(to: URL(fileURLWithPath: a[2]))
  print(how, String(format: "%.2f", share))
  exit(0)
}

// ① 전경 분리
if #available(macOS 14.0, *) {
  let req = VNGenerateForegroundInstanceMaskRequest()
  if (try? handler.perform([req])) != nil, let obs = req.results?.first, !obs.allInstances.isEmpty {
    // 덩어리별 넓이를 재서 가장 큰 것 하나만 쓴다(옆 접시·병 제외)
    var best: (IndexSet, CGRect, CGFloat)? = nil
    var big = 0  // 넓이 4% 넘는 덩어리 수 — 2 이상이면 엉뚱한 것을 골랐을 수 있어 사람이 확인
    for i in obs.allInstances {
      guard let buf = try? obs.generateScaledMaskForImage(forInstances: IndexSet(integer: i), from: handler) else { continue }
      let m = CIImage(cvPixelBuffer: buf)
      let avg = m.applyingFilter("CIAreaAverage", parameters: [kCIInputExtentKey: CIVector(cgRect: m.extent)])
      var px = [UInt8](repeating: 0, count: 4)
      ctx.render(avg, toBitmap: &px, rowBytes: 4, bounds: CGRect(x: 0, y: 0, width: 1, height: 1), format: .RGBA8, colorSpace: nil)
      let share = CGFloat(px[0]) / 255
      // 테두리 상자: 마스크를 줄여서 훑는다
      let w = 128, h = 128
      let small = m.transformed(by: CGAffineTransform(scaleX: CGFloat(w) / m.extent.width, y: CGFloat(h) / m.extent.height))
      var bm = [UInt8](repeating: 0, count: w * h * 4)
      ctx.render(small, toBitmap: &bm, rowBytes: w * 4, bounds: CGRect(x: 0, y: 0, width: w, height: h), format: .RGBA8, colorSpace: nil)
      var x0 = w, x1 = -1, y0 = h, y1 = -1
      for y in 0..<h { for x in 0..<w where bm[(y * w + x) * 4] > 127 { x0 = min(x0, x); x1 = max(x1, x); y0 = min(y0, y); y1 = max(y1, y) } }
      if x1 < 0 { continue }
      if share > 0.04 { big += 1 }
      // 비트맵은 위에서 아래, CIImage 는 아래에서 위
      let r = CGRect(x: CGFloat(x0) / CGFloat(w) * full.width, y: (1 - CGFloat(y1 + 1) / CGFloat(h)) * full.height,
                     width: CGFloat(x1 - x0 + 1) / CGFloat(w) * full.width, height: CGFloat(y1 - y0 + 1) / CGFloat(h) * full.height)
      if best == nil || share > best!.2 { best = (IndexSet(integer: i), r, share) }
    }
    if let b = best, b.2 > 0.04, let buf = try? obs.generateMaskedImage(ofInstances: b.0, from: handler, croppedToInstancesExtent: false) {
      save(CIImage(cvPixelBuffer: buf), square(b.1, pad: 0.12), big > 1 ? "mask-check" : "mask", b.2)
    }
  }
}
// ② 주목 영역
let sal = VNGenerateObjectnessBasedSaliencyImageRequest()
if (try? handler.perform([sal])) != nil, let o = sal.results?.first, let objs = o.salientObjects, !objs.isEmpty {
  var u = objs[0].boundingBox
  for x in objs.dropFirst() { u = u.union(x.boundingBox) }
  let r = CGRect(x: u.minX * full.width, y: u.minY * full.height, width: u.width * full.width, height: u.height * full.height)
  var box = square(r, pad: 0.06)
  if box.width > min(full.width, full.height) { let s = min(full.width, full.height); box = CGRect(x: r.midX - s / 2, y: r.midY - s / 2, width: s, height: s) }
  box.origin.x = min(max(box.minX, 0), full.width - box.width); box.origin.y = min(max(box.minY, 0), full.height - box.height)
  save(src, box, "saliency", u.width * u.height)
}
// ③ 가운데
let s = min(full.width, full.height)
save(src, CGRect(x: full.midX - s / 2, y: full.midY - s / 2, width: s, height: s), "center", 1)
