# Kindle Fire 1st Gen (Otter) Kiosk Project

This repository contains the tools, scripts, and documentation required to revive a 2011 Amazon Kindle Fire 1st Generation (D01400) and repurpose it as a dedicated Home Assistant Kiosk.

## Project Highlights
- **Target OS:** CyanogenMod 11 (Android 4.4.4 KitKat).
- **Final Firmware Root:** Successfully rooted stock version **6.3.4** using CVE-2013-6282.
- **Aggressive Optimization:** Custom debloat scripts tailored for 512MB RAM, achieving ~40MB free RAM for browser operations.
- **Kiosk Mode:** Configured for permanent screen-on and minimal background interference.

## Repository Contents
- `ROOT_GUIDE.md`: Technical details on kernel offsets, rooting, and bootloader flashing.
- `exploit_6282_fixed.c`: C source for the local root exploit.
- `simple_su.c`: Source for the lightweight SUID root wrapper.
- `debloat_cm11.sh`: Initial debloat for general usage.
- `kiosk_debloat.sh`: Aggressive debloat for dedicated kiosk usage.

## Software Stack
- **Bootloader:** Custom U-Boot (Hashcode 2014 port)
- **Recovery:** TWRP 2.8.1.0
- **ROM:** CyanogenMod 11.0 Nightly (2016-08-15)
- **Browser:** Firefox 68.11.0 (Final Android 4.4 build)

## Quick Start
1. Follow `ROOT_GUIDE.md` to gain root on stock 6.3.4.
2. Flash U-Boot and TWRP via Fastboot.
3. Install CM11 and Gapps.
4. Run `kiosk_debloat.sh` via ADB.
5. Install a modern browser (Firefox or Fully Kiosk Legacy) and point it to your Dashboard.

## Credits & Resources
- **Original Port:** Hashcode (XDA)
- **Files Archive:** [Internet Archive CyanogenMod Collection](https://archive.org/details/cyanogenmod-archive)

## Acknowledgements
- **Gemini:** For the deep-dive research into kernel offsets, exploit implementation, and orchestrating the restoration process.
