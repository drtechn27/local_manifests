#!/usr/bin/env bash
# Idempotent LineageOS 24.0 (Android 17) workspace bootstrap for Infinix HOT 40 Pro (X6837)

set -eo pipefail

WORKSPACE_DIR="${WORKSPACE_DIR:-$PWD}"
LOCAL_MANIFESTS_URL="${LOCAL_MANIFESTS_URL:-https://github.com/drtechn27/local_manifests.git}"
LOCAL_MANIFESTS_BRANCH="${LOCAL_MANIFESTS_BRANCH:-lineage-24.0}"
BUILD_VARIANT="${BUILD_VARIANT:-userdebug}"
CCACHE_SIZE="${CCACHE_SIZE:-100G}"
JOBS="${JOBS:-$(nproc)}"

for cmd in repo git git-lfs; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "ERROR: '$cmd' not found in PATH. Please install it before running this script." >&2
        exit 1
    fi
done

mkdir -p "$WORKSPACE_DIR"
cd "$WORKSPACE_DIR"

echo "==> [1/6] Initializing git-lfs"
git lfs install --skip-repo

echo "==> [2/6] Initializing LineageOS 24.0 repo manifest"
if [ ! -d ".repo/manifests" ]; then
    repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
else
    echo "    .repo/manifests already initialized; skipping repo init"
fi

echo "==> [3/6] Syncing local_manifests (${LOCAL_MANIFESTS_BRANCH})"
mkdir -p .repo
if [ -d ".repo/local_manifests/.git" ]; then
    git -C .repo/local_manifests fetch origin "$LOCAL_MANIFESTS_BRANCH"
    git -C .repo/local_manifests checkout -B "$LOCAL_MANIFESTS_BRANCH" "origin/$LOCAL_MANIFESTS_BRANCH"
elif [ -e ".repo/local_manifests" ]; then
    echo "ERROR: .repo/local_manifests exists but is not a git repository." >&2
    exit 1
else
    git clone -b "$LOCAL_MANIFESTS_BRANCH" "$LOCAL_MANIFESTS_URL" .repo/local_manifests
fi

echo "==> [4/6] Syncing source tree (jobs=${JOBS})"
repo sync -c --no-clone-bundle --no-tags -j"$JOBS"

echo "==> [5/6] Configuring ccache"
if command -v ccache >/dev/null 2>&1; then
    export USE_CCACHE=1
    export CCACHE_EXEC="$(command -v ccache)"
    ccache -M "$CCACHE_SIZE"
    ccache -o compression=true
else
    echo "    WARNING: ccache not found; skipping ccache setup"
fi

echo "==> [6/6] Preparing build environment & Fenrir patches (breakfast X6837)"
# Disable nounset around AOSP/LineageOS envsetup.sh and breakfast
set +u
# shellcheck disable=SC1091
source build/envsetup.sh
breakfast X6837 "$BUILD_VARIANT"

echo ""
echo "Workspace ready for X6837 (lineage_X6837-cp2a-${BUILD_VARIANT})."
echo "Start the build with:"
echo "  mka bacon"
