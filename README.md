# LineageOS 24.0 (Android 17) Local Manifests — Infinix HOT 40 Pro (`X6837`)

Local manifest and bootstrap script for building **LineageOS 24.0** (`lineage_X6837-cp2a-userdebug`) for the **Infinix HOT 40 Pro (`X6837`, MT6789)**.

## Usage on Build Server

```bash
curl -fsSL https://raw.githubusercontent.com/drtechn27/local_manifests/lineage-24.0/setup_server.sh | bash
```

Or run manually in your LineageOS build directory:

```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
git clone -b lineage-24.0 https://github.com/drtechn27/local_manifests.git .repo/local_manifests
repo sync -c --no-clone-bundle --no-tags -j$(nproc)
source build/envsetup.sh
breakfast X6837
mka bacon
```
