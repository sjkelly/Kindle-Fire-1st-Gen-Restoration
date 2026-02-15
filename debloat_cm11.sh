#!/bin/bash
# CM11 Debloat Script for Kindle Fire 1st Gen (512MB RAM)

PACKAGES=(
    "com.cyanogenmod.account"        # CM Account
    "com.android.wallpaper.holospiral"
    "com.android.galaxy4"
    "com.android.noisefield"
    "com.android.magicsmoke"
    "com.android.phasebeam"
    "com.android.musicvis"
    "com.android.wallpaper.livepicker"
    "org.cyanogenmod.wallpapers.photophase"
    "com.cyanogenmod.wallpapers"
    "com.android.dreams.phototable"   # Screen saver
    "com.android.dreams.basic"        # Screen saver
    "com.android.videoeditor"         # RAM hog
    "com.android.exchange"            # Unless you use corporate email
    "com.android.printspooler"        # Unlikely to print from Kindle 1
    "com.svox.pico"                   # Text-to-speech
    "org.cyanogenmod.bugreport"
    "com.cyanogenmod.updater"         # No more CM11 updates anyway
    "com.android.onetimeinitializer"
    "com.android.htmlviewer"
    "com.android.camera2"             # Kindle Fire 1 has no camera!
)

for pkg in "${PACKAGES[@]}"; do
    echo "Disabling $pkg..."
    adb shell "pm disable-user $pkg"
done

echo "Debloat complete. Your 512MB RAM will thank you."
