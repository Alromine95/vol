#!/bin/bash

rm -rf .repo/local_manifests
echo "=====local manifest cloned yay====="


# repo init rom
repo init -u https://github.com/Aurora-AOSP/manifest.git -b cnb --git-lfs --depth=1
echo "=================="
echo "Repo init success"
echo "=================="

# Local manifests
git clone https://github.com/Alromine95/dt.git -b main .repo/local_manifests
echo "============================"
echo "Local manifest clone success"
echo "============================"

# Build Sync
repo sync -c -j200 --force-sync --no-clone-bundle --no-tags;

repo sync -j4 --fail-fast;



echo "============="
echo "Sync success"
echo "============="

# Export
export BUILD_USERNAME=Qbhi
export BUILD_HOSTNAME=server
export BUILD_BROKEN_MISSING_REQUIRED_MODULES=true
export IGNORE_PATCH_ERRORS=true
export WITH_GMS=false
echo "======= Export Done ======"

#Fixing patchs
git -C frameworks/av am --abort 2>/dev/null || true
git -C frameworks/base am --abort 2>/dev/null || true
git -C hardware/interfaces am --abort 2>/dev/null || true
git -C packages/modules/Bluetooth am --abort 2>/dev/null || true
git -C build/soong am --abort 2>/dev/null || true
git -C system/sepolicy am --abort 2>/dev/null || true


# Set up build environment
. build/envsetup.sh
echo "============="

# Lunch
lunch lineage_blossom-cp2a-eng

# Build
m aurora
