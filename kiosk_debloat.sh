#!/bin/bash
# CM11 Aggressive Kiosk Debloat for Kindle Fire 1st Gen

KIOSK_PACKAGES=(
    "com.andrew.apollo"              # Music Player
    "com.android.soundrecorder"
    "com.android.contacts"           # Kiosks don't need contacts
    "com.android.providers.contacts"
    "com.android.phone"              # No cellular on Kindle
    "com.android.providers.telephony"
    "com.android.bluetooth"          # No BT hardware
    "org.codeaurora.bluetooth"
    "com.android.calendar"
    "com.android.providers.calendar"
    "com.android.email"
    "com.android.deskclock"          # Use HA clock instead
    "com.android.gallery3d"
    "org.cyanogenmod.theme.chooser"
    "org.cyanogenmod.themes.provider"
    "org.cyanogenmod.voiceplus"
    "com.bel.android.dspmanager"
    "com.cyanogenmod.lockclock"
    "com.android.printspooler"
    "com.android.externalstorage"    # Might be needed, but usually not for HA
    "com.android.sharedstoragebackup"
    "com.android.backupconfirm"
)

for pkg in "${KIOSK_PACKAGES[@]}"; do
    echo "Kiosk Debloat: Disabling $pkg..."
    adb shell "pm disable-user $pkg"
done

echo "Kiosk debloat complete."
