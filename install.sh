swiftc -o zenDisk main.swift -framework AppKit

mkdir -p zenDisk.app/Contents/MacOS
mkdir -p zenDisk.app/Contents/Resources

mv zenDisk zenDisk.app/Contents/MacOS/

echo '<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>zenDisk</string>

    <key>CFBundleIdentifier</key>
    <string>com.zenberry.zendisk</string>

    <key>CFBundleName</key>
    <string>zenDisk</string>

    <key>CFBundleVersion</key>
    <string>1.0</string>

    <key>CFBundlePackageType</key>
    <string>APPL</string>

    <key>LSUIElement</key>
    <string>1</string>
</dict>
</plist>' > zenDisk.app/Contents/Info.plist

open zenDisk.app
