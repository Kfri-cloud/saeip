#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
APP="$PWD/build/새잎.app"
RES="$APP/Contents/Resources"
mkdir -p "$RES" "$APP/Contents/MacOS" build/AppIcon.iconset
if [ -z "${DATA:-}" ]; then
  curl --fail --location --retry 3 -o build/data.zip https://github.com/Kfri-cloud/saeip/releases/download/v2.2.0/Saeip-v2.2.0-win-x64.zip
  echo '21fbe43004c11c5a16c19be9e309d4f92d143bf8ccdf04773c1cf8ac8b8771eb  build/data.zip' | shasum -a 256 -c -
  unzip -oq build/data.zip 'Saeip/data/*.sqlite3' 'Saeip/data/*.txt' 'Saeip/data/*.md' -d build
  DATA=build/Saeip/data
fi
python3 prepare.py "$DATA" "$RES"
cp reader.js "$RES/"
cp Info.plist "$APP/Contents/"
for n in 16 32 128 256 512; do
  for factor in 1 2; do
    size=$((n * factor))
    suffix=""; if [[ "$factor" == 2 ]]; then suffix="@2x"; fi
    sips -z "$size" "$size" ../docs/images/Saeip-logo.png --out "build/AppIcon.iconset/icon_${n}x${n}${suffix}.png" >/dev/null
  done
done
iconutil -c icns build/AppIcon.iconset -o "$RES/AppIcon.icns"
for arch in arm64 x86_64; do
  swiftc -swift-version 5 -O -target "$arch-apple-macosx13.0" main.swift Words.swift -o "build/$arch"
done
EXE="$APP/Contents/MacOS/Saeip"
lipo -create build/arm64 build/x86_64 -output "$EXE"
lipo "$EXE" -verify_arch arm64 x86_64
codesign --force --sign - "$APP"
codesign --verify --strict --deep "$APP"
"$EXE" --test
"$EXE" --ui-test
ditto -c -k --keepParent "$APP" build/Saeip-macOS-universal.zip
cd build
CHECK=$(mktemp -d)
ditto -x -k Saeip-macOS-universal.zip "$CHECK"
codesign --verify --strict --deep "$CHECK/새잎.app"
"$CHECK/새잎.app/Contents/MacOS/Saeip" --test
mkdir -p "$CHECK/root"
ditto "$APP" "$CHECK/root/새잎.app"
pkgbuild --analyze --root "$CHECK/root" "$CHECK/components.plist"
/usr/libexec/PlistBuddy -c "Set :0:BundleIsRelocatable false" "$CHECK/components.plist"
pkgbuild --root "$CHECK/root" --component-plist "$CHECK/components.plist" --install-location /Applications --identifier cloud.kfri.saeip.mac --version 2.2.0.3 --ownership recommended Saeip-macOS-Setup.pkg
pkgutil --expand-full Saeip-macOS-Setup.pkg "$CHECK/pkg"
find "$CHECK/pkg" -type f | head -40
PACKED=$(find "$CHECK/pkg" -type f -name Saeip -print | head -n 1)
test -n "$PACKED"
cmp "$PACKED" "$EXE"
shasum -a 256 Saeip-macOS-universal.zip Saeip-macOS-Setup.pkg > SHA256SUMS.txt

