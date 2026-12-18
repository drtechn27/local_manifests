# LineageOS 24.0 Local Manifests — Infinix HOT 40 Pro (`X6837`) [STAGING]

This **`staging`** branch is the **experimental / upstream-testing** track for **LineageOS 24.0 (Android 17)** on the **Infinix HOT 40 Pro (`X6837`, MT6789)**.

- All `drtechn27/*` device repositories in [`x6837.xml`](./x6837.xml) track `revision="staging"`.
- The stable release baseline lives on branch [`lineage-24.0`](https://github.com/drtechn27/local_manifests/tree/lineage-24.0).

## Quickstart (Staging Build Server)

```bash
mkdir -p ~/lineage-24.0-staging && cd ~/lineage-24.0-staging && curl -fsSL https://raw.githubusercontent.com/drtechn27/local_manifests/staging/setup_server.sh | bash
```

Then start the build:

```bash
mka bacon
```

## Repositories in `x6837.xml` (`staging`)

| Path | Repository | Branch | Notes |
| :--- | :--- | :--- | :--- |
| `device/infinix/X6837` | [`drtechn27/device_infinix_X6837`](https://github.com/drtechn27/device_infinix_X6837/tree/staging) | `staging` | Device tree (test experimental/upstream changes here) |
| `vendor/infinix/X6837` | [`drtechn27/vendor_infinix_X6837`](https://github.com/drtechn27/vendor_infinix_X6837/tree/staging) | `staging` | Vendor blobs (sync from upstream `main`, not `infinityX`) |
| `device/infinix/X6837-kernel` | [`drtechn27/device_infinix_X6837-kernel`](https://github.com/drtechn27/device_infinix_X6837-kernel/tree/staging) | `staging` | Prebuilt kernel, DTB/DTBO, and modules |
| `vendor/mediatek/ims` | [`drtechn27/android_vendor_mediatek_ims`](https://github.com/drtechn27/android_vendor_mediatek_ims/tree/staging) | `staging` | MediaTek IMS stack |
| `vendor/sony/dolby` | [`drtechn27/hardware_dolby_lunaris`](https://github.com/drtechn27/hardware_dolby_lunaris/tree/staging) | `staging` | Dolby Atmos (Android 17 CP2A) |
| `hardware/mediatek` | [`halcyonproject/hardware_mediatek`](https://github.com/halcyonproject/hardware_mediatek) | `17.0` | Retains `aidl/codec2` & `wlan/libwifi-hal-wrapper` |
| `device/mediatek/sepolicy_vndr` | [`LineageOS/android_device_mediatek_sepolicy_vndr`](https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr) | `lineage-24.0` | MediaTek vendor SELinux policies |

## Documentation

* [Dependency Audit & Compatibility Fixes](./docs/AUDIT_AND_FIXES.md)
* [Release (`lineage-24.0`) vs Staging (`staging`) Workflow](./docs/WORKFLOW_STAGING_RELEASE.md)
