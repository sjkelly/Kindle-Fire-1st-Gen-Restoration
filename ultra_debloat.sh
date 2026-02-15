#!/bin/bash
# Ultra Debloat for Kindle Fire Kiosk

ULTRA_PACKAGES=(
    "com.android.calculator2"
    "com.android.browser"            # You are using Chrome 81 now
    "com.android.vpndialogs"         # Unless you use a VPN on the tablet
    "com.android.pacprocessor"       # Proxy Auto-Config
    "com.android.proxyhandler"
    "jackpal.androidterm"            # Terminal app
    "com.android.smspush"            # No SMS hardware
    "com.android.development"        # Development tools
    "com.android.providers.userdictionary"
    "com.android.documentsui"        # Files app
    "com.cyanogenmod.filemanager"
    "com.android.wallpapercropper"
    "com.android.providers.downloads.ui"
)

for pkg in "${ULTRA_PACKAGES[@]}"; do
    echo "Ultra Debloat: Disabling $pkg..."
    adb shell "pm disable-user $pkg"
done

echo "System is now as lean as possible."
