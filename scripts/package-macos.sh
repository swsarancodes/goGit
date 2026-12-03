#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
cargo build --locked --target-dir target --release -p gogit

release=target/release
contents="$release/goGit.app/Contents"
icon=apps/desktop/assets/gogit-icon.png
version=$(awk -F '"' '/^version =/ { print $2; exit }' apps/desktop/Cargo.toml)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
iconset="$stage/goGit.iconset"
mkdir -p "$iconset" "$contents/MacOS" "$contents/Resources"

for size in 16 32 128 256 512; do
    sips -z "$size" "$size" "$icon" --out "$iconset/icon_${size}x${size}.png" >/dev/null
    double=$((size * 2))
    sips -z "$double" "$double" "$icon" --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
done

iconutil -c icns "$iconset" -o "$contents/Resources/goGit.icns"
install -m 755 "$release/gogit" "$contents/MacOS/goGit"
cp LICENSE "$contents/Resources/LICENSE"
cat > "$contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key><string>goGit</string>
    <key>CFBundleDisplayName</key><string>goGit</string>
    <key>CFBundleExecutable</key><string>goGit</string>
    <key>CFBundleIdentifier</key><string>io.github.swsarancodes.gogit</string>
    <key>CFBundleIconFile</key><string>goGit.icns</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>$version</string>
    <key>CFBundleVersion</key><string>$version</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST

codesign --force --sign - "$release/goGit.app"
echo "Built $release/goGit.app"
