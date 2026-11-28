# Device tree - General Mobile GM 21 Plus (G510)

MT6765G / Helio G35, 8x Cortex-A53, 4 GB RAM, 720x1600, Android 12 (SP1A.210812.016,SDK 31), eMMC, A/B, dynamic partitions.

This tree was generated from the stock ROM with `aospdtgen` and corrected against the stock
boot image, scatter file, DTB/DTBO and kernel build config. It contains:

- `BoardConfig.mk` - partition sizes from `MT6765_Android_scatter.txt`, kernel base/cmdline from `boot_a.img`
- `rootdir/etc/fstab.mt6765` - the stock first-stage fstab (logical system/vendor/product)
- `rootdir/etc/init.mt6765*.rc` - stock init scripts
- `manifest.xml` - VINTF manifest from the vendor partition
- `system.prop`, `vendor.prop`, `product.prop` - stock properties
- `prebuilts/kernel`, `prebuilts/dtb.img`, `prebuilts/dtbo.img` - stock kernel and device trees
- `proprietary-files.txt` + `extract-files.py` + `setup-makefiles.py` - LineageOS 22+ format

## Build

Target branch: LineageOS 19.1 (Android 12) or a newer branch with the matching VNDK.
The vendor tree lives in `vendor/general/g510` (separate repository).

```bash
mkdir -p ~/android/lineage/.repo/local_manifests
# add a local manifest pointing at device/general/g510 and vendor/general/g510
repo sync device/general/g510 vendor/general/g510
source build/envsetup.sh
breakfast g510
mka bacon
```

## Regenerate the vendor tree

```bash
cd device/general/g510
PYTHONPATH=<lineage>/tools/extract-utils python3 extract-files.py /path/to/system_dump
```

The dump must contain `system/`, `vendor/`, `product/` and `boot.img` / `dtbo.img` at its root.

## Known gaps

- Kernel is prebuilt from the stock ROM. A kernel source tree is still needed for a fully
  source-built ROM; `TARGET_FORCE_PREBUILT_KERNEL := true` is set so this tree builds alone.
- Eight camera/RIL libraries had corrupt inode sizes in the dump and are commented out in
  `proprietary-files.txt`; extract them from a running rooted device to restore full camera/RIL.
