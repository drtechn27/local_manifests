# Release (`lineage-24.0`) vs Staging (`staging`) Workflow

Your GitHub mirrors under `drtechn27` are independent forks of upstream repositories. Upstream maintainers (`god-dark-z/*`) cannot overwrite your branches, and you keep two isolated tracks:

| Branch | Purpose | Risk Level |
| :--- | :--- | :--- |
| **`lineage-24.0`** | **Release / Stable** baseline (audited & patched) | Known good baseline; only update after testing |
| **`staging`** | **Experiment / Upstream Sync** sandbox | Safe place to pull upstream WIP changes or test fixes |

---

## 1. Building on a Linux Build Server

### Build Release (`lineage-24.0`)
```bash
mkdir -p ~/lineage-24.0 && cd ~/lineage-24.0
curl -fsSL https://raw.githubusercontent.com/drtechn27/local_manifests/lineage-24.0/setup_server.sh | bash
```

### Build Staging (`staging`)
```bash
mkdir -p ~/lineage-24.0-staging && cd ~/lineage-24.0-staging
curl -fsSL https://raw.githubusercontent.com/drtechn27/local_manifests/staging/setup_server.sh | bash
```

Once `setup_server.sh` completes `repo sync` and `breakfast X6837` (selecting `lineage_X6837-cp2a-userdebug`), start the ROM build:
```bash
mka bacon
```

> **Switching an existing tree between `lineage-24.0` and `staging`:**
> ```bash
> git -C .repo/local_manifests fetch origin
> git -C .repo/local_manifests checkout -B staging origin/staging   # or lineage-24.0
> repo sync -c --no-clone-bundle --no-tags -j$(nproc)
> ```

---

## 2. Pulling New Upstream Updates Safely into `staging`

Never pull untested upstream commits directly into `lineage-24.0`. Always test in `staging` first:

### Option A: Using GitHub Web UI
1. Open your fork on GitHub (e.g., `https://github.com/drtechn27/device_infinix_X6837`).
2. Switch to branch **`staging`**.
3. If `staging` tracks the same branch name upstream (`lineage-24.0` for device), click **Sync fork** (or open a Pull Request from `god-dark-z:<branch>` into `drtechn27:staging`).

### Option B: On the Build Server via Git (Recommended when upstream branch names differ)
| Repo (`drtechn27/...`) | Upstream Repo (`god-dark-z/...`) | Upstream Branch |
| :--- | :--- | :--- |
| `device_infinix_X6837` | `god-dark-z/device_infinix_X6837` | `lineage-24.0` |
| `vendor_infinix_X6837` | `god-dark-z/vendor_infinix_X6837` | `main` |
| `device_infinix_X6837-kernel` | `god-dark-z/device_infinix_X6837-kernel` | `main` |
| `android_vendor_mediatek_ims` | `god-dark-z/android_vendor_mediatek_ims` | `seventeen` |
| `hardware_dolby_lunaris` | `god-dark-z/hardware_dolby_lunaris` | `infinityX` |

Example inside `device/infinix/X6837` (or `vendor/infinix/X6837`):
```bash
git remote add upstream https://github.com/god-dark-z/device_infinix_X6837.git 2>/dev/null || true
git fetch upstream
git checkout staging
git merge upstream/lineage-24.0
# Resolve any conflicts, test build with mka bacon, then push:
git push origin staging
```

*(Watch out on `vendor_infinix_X6837`: pull from `upstream/main`, **not** `upstream/infinityX`.)*

---

## 3. Promoting `staging` to Release (`lineage-24.0`)

Once a `staging` build compiles cleanly and passes boot/hardware testing on your X6837:

1. **Via GitHub UI:** Open a Pull Request from **`staging`** -> **`lineage-24.0`** on each updated repository and merge it.
2. **Or via CLI:**
   ```bash
   git checkout lineage-24.0
   git merge --ff-only staging   # or git merge staging
   git push origin lineage-24.0
   ```
3. *(Optional)* Tag known-good releases so you can always revert:
   ```bash
   git tag -a v24.0-YYYYMMDD -m "Verified working X6837 build"
   git push origin v24.0-YYYYMMDD
   ```
