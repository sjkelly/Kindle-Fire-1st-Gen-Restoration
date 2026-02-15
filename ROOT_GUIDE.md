# Kindle Fire 1st Gen (otter) Restoration Guide - Technical Deep Dive

This guide provides a detailed technical record of the exploitation and restoration of the Amazon Kindle Fire 1st Gen (D01400) running software version **6.3.4**.

## 1. Environment Setup
A Debian 12 (Bookworm) host was used for cross-compilation.

### Toolchain
The Linaro GCC 4.9 Baremetal toolchain is required for both the custom U-Boot and the static ARM binaries.
- **URL:** `https://releases.linaro.org/components/toolchain/binaries/4.9-2017.01/arm-eabi/gcc-linaro-4.9.4-2017.01-x86_64_arm-eabi.tar.xz`
- **Path Setup:**
  ```bash
  export CROSS_COMPILE=$PWD/gcc-linaro-4.9.4-2017.01-x86_64_arm-eabi/bin/arm-eabi-
  ```

## 2. Root Exploitation (CVE-2013-6282)
The Kindle Fire 6.3.4 firmware uses a 2.6.35.7 kernel vulnerable to a missing check in the `get_user` and `put_user` macros, allowing arbitrary kernel read/write.

### Kernel Symbol Discovery
Symbols were extracted directly from the running kernel via `/proc/kallsyms`. Note that `adbd` on this firmware runs as `shell` (UID 2000), which has permission to read the symbol table.

**Target Symbols (6.3.4):**
| Symbol | Address | Purpose |
| :--- | :--- | :--- |
| `prepare_kernel_cred` | `0xc00a714c` | Create new root credentials |
| `commit_creds` | `0xc00a72dc` | Apply credentials to current task |
| `ptmx_fops` | `0xc0260ac8` | Target for function pointer overwrite |

### The Exploit Strategy
1. **Compilation:** The exploit (`exploit_6282.c`) was compiled statically to avoid dependency issues with the device's aging `libc.so`.
   ```bash
   $CROSS_COMPILE"gcc -static -fno-stack-protector exploit_6282.c -o exploit_6282
   ```
2. **Execution:** The exploit overwrites the `open` function pointer in the `ptmx_fops` structure with a shellcode stub that calls `commit_creds(prepare_kernel_cred(0))`.
3. **Trigger:** Accessing `/dev/ptmx` triggers the escalated privilege.

### Persistent Root Path
Since `/system` is normally read-only, we remounted it:
```bash
mount -o remount,rw /dev/block/mmcblk0p9 /system
```
A custom C wrapper (`simple_su.c`) was compiled and placed at `/system/bin/su` with the SUID bit set (`chmod 4755`). This wrapper bypasses the lack of a proper Android `su` daemon.

## 3. Partition Mapping
The Kindle Fire 1st Gen uses a specific partition layout on its 8GB eMMC (`/dev/block/mmcblk0`):
- `p1`: `xloader`
- `p2`: `bootloader`
- `p3`: `dkernel`
- `p4`: `dfs` (Contains `idme` / `bootmode` data)
- `p5`: `recovery`
- `p6`: `devconf`
- `p7`: `boot`
- `p8`: `media` (Internal Storage / SDCard)
- `p9`: `system`
- `p10`: `cache`
- `p11`: `userdata`

## 4. Bootloader Transition
The stock bootloader does not respond to standard `adb reboot bootloader` commands.

### Fastboot Injection
The `fbmode` utility (from the XDA community) was used to write the value `4002` to the `bootmode` offset in the `dfs` partition. 
- **Mode 4002:** Forces the device to stop in Fastboot mode on next boot.
- **Mode 5001:** Forces the device into Recovery mode.
- **Mode 4000:** Normal boot.

### Custom U-Boot (Hashcode Port)
To boot modern Linux kernels (3.x+), the custom `u-boot` with device tree support is required.
```bash
git clone https://github.com/hansemro/kf_u-boot.git
make ARCH=arm omap4_kc1
fastboot flash bootloader u-boot.bin
```

## 5. System Restoration (CM11)
### Wipe Procedure (TWRP)
A "Clean Flash" is mandatory when moving from the Amazon 6.3.4 (Gingerbread) base to CM11 (KitKat):
- Wipe `System`: Removes the Amazon framework.
- Wipe `Data`: Removes old app databases.
- Wipe `Android Secure`: Clears encrypted legacy app data.
- **Note:** Do NOT wipe `mmcblk0p8` (Internal Storage) if your ROM zips are stored there.

### Memory Optimization
CM11 includes a `zram` implementation. For the Kindle's 512MB RAM, the following sysctl tweaks are recommended for Kiosk use:
- `vm.swappiness=100` (Aggressive use of zram)
- `vm.vfs_cache_pressure=150` (Keep RAM free for apps)
