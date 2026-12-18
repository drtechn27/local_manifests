# Dependency Audit & Compatibility Fixes — Infinix HOT 40 Pro (`X6837`)

Target: **LineageOS 24.0 (Android 17 / `cp2a`)** | SoC: **MediaTek MT6789 (Helio G99)**

## 1. Upstream Branch Audit Findings

### `vendor_infinix_X6837` (`main` vs `infinityX`) — Selected `main`
- `god-dark-z/vendor_infinix_X6837` contains two unrelated histories (`main` and `infinityX`).
- **`main`** matches `proprietary-files.txt` in `device_infinix_X6837@lineage-24.0` with **0 missing files** (the 8 line differences are `src:dst` aliases whose destination blobs exist in `main`).
- **`infinityX`** is missing 24+ files expected by `device_infinix_X6837` (including `tetheroffloadservice`, `audio.r_submix.mediatek.so`, `AVCSecureVdecCA_510.so`, `gralloc/*.xml`, `libalsautils-v31.so`, `libnxp_extamp_intf.so`) and ships prebuilt `android.hardware.memtrack-service.mediatek` + HIDL `android.hardware.media.c2@1.2-mediatek-64b`, which conflict with the AIDL services configured in `device.mk`.

### `android_vendor_mediatek_ims` (`seventeen` vs `seventeen-staging`)
- Both branches point to the exact same commit (`0349ba4b81`).

### `device_infinix_X6837-kernel` (`main`)
- All referenced files in `BoardConfig.mk` are present and consistent:
  - `Image.gz`, `dtbo.img`, `dtb/mt6789.dtb`, `kernel-headers/`
  - `ramdisk/modules.load` (175 modules), `ramdisk/modules.load.recovery` (203 modules), `vendor_dlkm/modules.load` (175 modules) — 0 missing `.ko` modules.

### External Dependencies Outside LineageOS 24.0 Default Manifest
1. **`hardware/mediatek` -> `halcyonproject/hardware_mediatek` (`17.0`)**
   - `LineageOS/android_hardware_mediatek@lineage-24.0` dropped both `aidl/codec2` and `wlan/libwifi-hal-wrapper`, while `device.mk` still packages `android.hardware.media.c2-mtk-service` and `libwifi-hal-wrapper:64`.
   - `halcyonproject/hardware_mediatek@17.0` retains both components alongside `MtkInCallService`, `lib_driver_cmd_mtk`, `libmtkperf_client`, `libaedv`, and MediaTek VINTF matrices.
2. **`device/mediatek/sepolicy_vndr` -> `LineageOS/android_device_mediatek_sepolicy_vndr` (`lineage-24.0`)**
   - Upstream `device_infinix_X6837/README.md` previously referenced `LineageOS/android_device_mediatek`, which does not exist (404). The real repository is `LineageOS/android_device_mediatek_sepolicy_vndr`, providing `SEPolicy.mk`.
3. **`vendor/sony/dolby` -> `drtechn27/hardware_dolby_lunaris` (mirrored from `god-dark-z/hardware_dolby_lunaris@infinityX`)**
   - `device.mk` inherits `vendor/sony/dolby/setup.mk`, which delegates to `dolby.mk` (adapted for Android 17 CP2A).
4. **Already included in LineageOS 24.0 default manifest:**
   - `hardware/lineage/compat`, `hardware/lineage/interfaces`, `device/lineage/sepolicy`, `hardware/nxp/nfc`, `hardware/google/interfaces`, `hardware/google/pixel`, `system/fs/fs_mgr`.

### Git LFS & File Sizes
- None of the mirrored repositories use Git LFS pointers or contain blobs >= 100 MiB (largest blob in `vendor_infinix_X6837` is `libmvpu_clc_cl_compiler.so` at `60.08 MiB`).

---

## 2. Compatibility Fixes Applied

### `drtechn27/device_infinix_X6837` (`lineage-24.0` & `staging`)
1. `5eb1823` — `X6837: lineage-24.0: Drop non-LineageOS OpenDelta overlay and unused GKI path`
   - Removed unused `COMMON_GKI_PATH := device/millennium/common-kernel` from `BoardConfig.mk`.
   - Removed non-LineageOS `OpenDeltaOverlayMT6789` from `device.mk` and deleted `overlay/OpenDeltaOverlayMT6789/` (LineageOS 24.0 uses `Updater`).
   - Removed duplicate `fastbootd` from `device.mk` (already included by `vendor/lineage/config/common.mk`).
   - Removed `hardware/mediatek/libaedv` from `PRODUCT_SOONG_NAMESPACES` (not an independent Soong namespace; part of `hardware/mediatek`).
   - Removed nonexistent `vendor.mediatek.hardware.{videotelephony@1.0,clientapi@1.0,rcs@2.0}.vendor` entries from `device.mk` (vendor prebuilts are packaged directly by `X6837-vendor.mk`).
2. `875c293` — `X6837: lineage-24.0: Fix Soong namespaces, radio targets, camera symlink, and README`
   - Removed `'hardware/mediatek/libaedv'` from `extract-files.py`.
   - Removed broken symlink entry `lib64/libacdk.so` from `symlink/camera.txt` (`mt6789/libacdk.so` does not exist in vendor).
   - Fixed `README.md` external dependency table (`device/mediatek/sepolicy_vndr` and `vendor/sony/dolby`).

### `drtechn27/vendor_infinix_X6837` (`lineage-24.0` & `staging`)
1. `2bd6a65` — `X6837: lineage-24.0: Fix libaedv namespace import and radio/wlan module conflicts`
   - Removed `"hardware/mediatek/libaedv"` from `soong_namespace.imports` in `Android.bp` (prevents Soong `namespace hardware/mediatek/libaedv does not exist` error).
   - Removed duplicate prebuilt modules `vendor.mediatek.hardware.mtkradioex@2.0`, `vendor.mediatek.hardware.mtkradioex@3.0`, `vendor.mediatek.hardware.netdagent@1.0`, and `wlan_assistant` from `Android.bp` and `X6837-vendor.mk` (built from source / HIDL interfaces in `hardware/mediatek`).
   - Removed duplicate `wlan_assistant.rc` and `SpeechVol_AudioParam.xml` copy entries from `X6837-vendor.mk`.

### `drtechn27/android_vendor_mediatek_ims` (`lineage-24.0` & `staging`)
1. `16748d3` — `X6837: lineage-24.0: Drop unused PRODUCT_PACKAGE typo in ims.mk`
   - Removed unused `PRODUCT_PACKAGE += libui_shim` block (typo for `PRODUCT_PACKAGES`, and `libui_shim` is not linked in `Android.bp`).

---

## 3. Bootloader Notes (Fenrir LK)
- `device/infinix/X6837/vendorsetup.sh` automatically applies 3 idempotent in-place patches during `source build/envsetup.sh` to:
  1. `system/fs/fs_mgr/libfs_avb/util.cpp`
  2. `system/core/fastboot/Android.bp`
  3. `system/core/fastboot/device/utility.cpp`
- `BoardConfig.mk` aborts the build if `FENRIR_PATCHES_FAILED` is non-empty, preventing unbootable OTA/AVB images on Fenrir-patched bootloaders.
