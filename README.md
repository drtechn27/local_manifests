# LineageOS 24.0 Local Manifests — Infinix HOT 40 Pro (`X6837`)

Workspace manifests and bootstrap scripts for building **LineageOS 24.0 (Android 17)** for the **Infinix HOT 40 Pro (`X6837`, MT6789)**.

- **Active Branch (`lineage-24.0`):** Stable **Release** baseline.
- **Experiment Branch ([`staging`](https://github.com/drtechn27/local_manifests/tree/staging)):** Testing sandbox for upstream updates and experimental fixes before promoting to `lineage-24.0`.

## Quickstart (Build Server)

```bash
mkdir -p ~/lineage-24.0 && cd ~/lineage-24.0 && curl -fsSL https://raw.githubusercontent.com/drtechn27/local_manifests/lineage-24.0/setup_server.sh | bash
```

Then start the build:

```bash
mka bacon
```

## Repositories in `x6837.xml`

| Path | Repository | Branch | Notes |
| :--- | :--- | :--- | :--- |
| `device/infinix/X6837` | [`drtechn27/device_infinix_X6837`](https://github.com/drtechn27/device_infinix_X6837) | `lineage-24.0` | Device tree + LineageOS 24.0 cleanup |
| `vendor/infinix/X6837` | [`drtechn27/vendor_infinix_X6837`](https://github.com/drtechn27/vendor_infinix_X6837) | `lineage-24.0` | Based on upstream `main` + namespace/conflict fixes |
| `device/infinix/X6837-kernel` | [`drtechn27/device_infinix_X6837-kernel`](https://github.com/drtechn27/device_infinix_X6837-kernel) | `lineage-24.0` | Prebuilt `Image.gz`, `dtbo.img`, DTB, modules, headers |
| `vendor/mediatek/ims` | [`drtechn27/android_vendor_mediatek_ims`](https://github.com/drtechn27/android_vendor_mediatek_ims) | `lineage-24.0` | Based on upstream `seventeen` + `ims.mk` fix |
| `vendor/sony/dolby` | [`drtechn27/hardware_dolby_lunaris`](https://github.com/drtechn27/hardware_dolby_lunaris) | `lineage-24.0` | Dolby Atmos (Android 17 CP2A) |
| `hardware/mediatek` | [`halcyonproject/hardware_mediatek`](https://github.com/halcyonproject/hardware_mediatek) | `17.0` | Retains `aidl/codec2` & `wlan/libwifi-hal-wrapper` |
| `device/mediatek/sepolicy_vndr` | [`LineageOS/android_device_mediatek_sepolicy_vndr`](https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr) | `lineage-24.0` | MediaTek vendor SELinux policies |

## Documentation

* [Dependency Audit & Compatibility Fixes](./docs/AUDIT_AND_FIXES.md)
* [Release (`lineage-24.0`) vs Staging (`staging`) Workflow](./docs/WORKFLOW_STAGING_RELEASE.md)
