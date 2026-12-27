#!/bin/bash
# iOS 배포: 맥에서 아카이브(서명 없음) → App Store 용 자동 서명 export → App Store Connect 업로드(Xcode 에 로그인된 Apple ID 사용)
#   → PC OneDrive(D:\OneDrive\app project\honbap\ios\)에 .ipa 백업. 코드를 push 할 때마다 실행.
#   bash tools/ios_release.sh [--no-build] [--no-upload]
# 전제: Xcode 에 Apple ID 로그인·팀 QP8QRMA9CC, App Store Connect 에 앱 레코드(번들 ID com.talkverse.honbap) 존재.
set -euo pipefail
APP="honbap"
PC="pc"  # ~/.ssh/config 별칭(Administrator@desktop-3ctm7d3)
TEAM="QP8QRMA9CC"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
export PATH=/opt/homebrew/bin:$PATH
ARCHIVE="build/ios/archive/Runner.xcarchive"
OUT="build/ios/ipa_appstore"

if [[ " $* " != *" --no-build "* ]]; then
  flutter build ipa --release --no-codesign --dart-define-from-file=config/dart_defines.json
fi
[ -d "$ARCHIVE" ] || { echo "아카이브 없음: $ARCHIVE" >&2; exit 1; }

# 서명 없는 아카이브에는 권한(entitlements)이 없어 export 가 'Apple 로 로그인'을 빼고 서명한다(빌드 45 사고).
# 팀에 등록 기기가 없어 개발용 프로파일로는 아카이브 서명이 안 되므로, 아카이브 안 앱에 임시(ad-hoc) 서명으로
# 권한만 실어 둔다 — export 가 이 권한을 읽어 App Store 프로파일과 맞춰 다시 서명한다.
ENT="build/ios/archive_entitlements.plist"
/usr/bin/python3 - "$ENT" <<PY
import plistlib, sys
e = plistlib.load(open("ios/Runner/Runner.entitlements", "rb"))
e["application-identifier"] = "$TEAM.com.talkverse.$APP"
e["com.apple.developer.team-identifier"] = "$TEAM"
plistlib.dump(e, open(sys.argv[1], "wb"))
PY
codesign --force --deep --sign - --entitlements "$ENT" "$ARCHIVE/Products/Applications/Runner.app"

plist() {  # $1 = export|upload
  cat <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>method</key><string>app-store-connect</string>
  <key>destination</key><string>$1</string>
  <key>signingStyle</key><string>automatic</string>
  <key>teamID</key><string>$TEAM</string>
  <key>uploadSymbols</key><true/>
</dict></plist>
P
}
plist export > build/ios/ExportOptions_export.plist
xcodebuild -exportArchive -allowProvisioningUpdates -archivePath "$ARCHIVE" \
  -exportOptionsPlist build/ios/ExportOptions_export.plist -exportPath "$OUT" | grep -E "error|EXPORT" || true
[ -f "$OUT/$APP.ipa" ] || { echo "export 실패" >&2; exit 1; }
# 권한이 실제로 들어갔는지 확인(없으면 올리지 않는다)
rm -rf build/ios/ipa_check && mkdir -p build/ios/ipa_check && unzip -q -o "$OUT/$APP.ipa" -d build/ios/ipa_check
codesign -d --entitlements - build/ios/ipa_check/Payload/Runner.app 2>/dev/null | grep -q "applesignin" \
  || { echo "export 된 앱에 Apple 로그인 권한이 없음 — 업로드 중단" >&2; exit 1; }
rm -rf build/ios/ipa_check

VER="$(grep '^version:' pubspec.yaml | awk '{print $2}')"
REV="$(git rev-parse --short HEAD)"
STAMP="$(TZ=Asia/Seoul date +%Y%m%d_%H%M)"
NAME="${APP}_${VER}_${STAMP}_${REV}_appstore.ipa"
ssh "$PC" "powershell -NoProfile -Command \"New-Item -ItemType Directory -Force -Path 'D:\\OneDrive\\app project\\$APP\\ios' | Out-Null\""
scp -q "$OUT/$APP.ipa" "$PC:D:/OneDrive/app project/$APP/ios/$NAME"
echo "백업 완료: OneDrive/app project/$APP/ios/$NAME"

if [[ " $* " != *" --no-upload "* ]]; then
  plist upload > build/ios/ExportOptions_upload.plist
  if xcodebuild -exportArchive -allowProvisioningUpdates -archivePath "$ARCHIVE" \
      -exportOptionsPlist build/ios/ExportOptions_upload.plist -exportPath build/ios/upload_log 2>&1 | grep -E "error|EXPORT|Upload"; then
    echo "App Store Connect 업로드 끝 — 처리(5~15분) 뒤 TestFlight 에 빌드가 나타난다."
  else
    echo "업로드 실패 — App Store Connect 에 앱 레코드(번들 ID com.talkverse.honbap)가 있는지 확인. 상세: 최신 /var/folders/**/Runner_*.xcdistributionlogs/IDEDistribution.standard.log" >&2
    exit 1
  fi
fi
