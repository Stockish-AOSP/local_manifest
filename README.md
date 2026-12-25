# Stockish-AOSP — Android 17 for Xiaomi Redmi Note 12 4G (`tapas` / `topaz`)

Stock AOSP 17 (`android-17.0.0_r2`, API 37) system framework and apps for the
Xiaomi Redmi Note 12 4G / 12 4G NFC (SM6225 / `bengal`), with the LineageOS / QTI
vendor HALs and sepolicy required by the tapas proprietary vendor blobs.

**Product:** `stockish_tapas` (`lunch stockish_tapas-user`)
**Device tree:** `device/xiaomi/tapas` → `stockish_tapas.mk`
**Kernel:** prebuilt GKI 5.15 + vendor modules from `device/xiaomi/tapas-kernel`

## Option A — Unified manifest (recommended)

```bash
mkdir ~/stockish && cd ~/stockish
repo init -u https://github.com/Stockish-AOSP/manifest \
  -b android-17.0.0_r2 \
  --depth=1
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
```

## Option B — AOSP 17 + local manifest

```bash
mkdir ~/stockish && cd ~/stockish
repo init -u https://android.googlesource.com/platform/manifest \
  -b android-17.0.0_r2 \
  --no-use-superproject --depth=1
git clone https://github.com/Stockish-AOSP/local_manifest.git .repo/local_manifests
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
```

## Build

Ubuntu 22.04 / 24.04 x86_64, `repo` installed, >= 16 GB RAM, >= 400 GB free disk.

```bash
sudo apt-get update && sudo apt-get install -y \
  git-core gnupg flex bison build-essential zip curl zlib1g-dev \
  libc6-dev-i386 libncurses5 libssl-dev libxml2-utils xsltproc \
  unzip python3 openjdk-17-jdk rsync ccache img2simg

source build/envsetup.sh
lunch stockish_tapas-user
mka bacon
```

Outputs: `out/target/product/tapas/` (super empties + `boot.img`, `init_boot.img`,
`vendor_boot.img`, `dtbo.img`, `vbmeta.img`, `vbmeta_system.img`, etc.).

### Flash (A/B device, fastbootd)

```bash
fastboot flash boot boot.img
fastboot flash init_boot init_boot.img
fastboot flash vendor_boot vendor_boot.img
fastboot flash dtbo dtbo.img
fastboot flash vbmeta vbmeta.img --disable-verity --disable-verification
fastboot flash vbmeta_system vbmeta_system.img --disable-verity --disable-verification
fastboot reboot fastboot
fastboot flashall
```

`stockish_tapas.mk` is pure AOSP for the system side. The following LineageOS
repos are present only because `BoardConfig.mk` / `device.mk` and the tapas
vendor blobs reference them: `device/lineage/sepolicy`,
`hardware/lineage/interfaces`, `vendor/qcom/opensource/{healthd-ext,usb,vibrator}`,
`hardware/qcom-caf/bootctrl`, `hardware/google/pixel`,
`packages/resources/devicesettings`. `vendor/lineage` is **not** in the manifest.

## Repos

All non-AOSP repos are forked under https://github.com/Stockish-AOSP with the
revision pinned in `default.xml` / `local_manifest.xml`.
