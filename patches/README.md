# Changes in other LineageOS projects

The ROM is LineageOS `lineage-24.0`, synced on 2026-12-22, plus the repositories below.

## Forks

| Path | Repository | Branch |
| --- | --- | --- |
| `device/samsung/a52xq` | `Sbase25/android_device_samsung_a52xq` | `lineage-24.0` |
| `device/samsung/sm7225-common` | `Sbase25/android_device_samsung_sm7225-common` | `lineage-24.0` |
| `kernel/samsung/sm7225` | `Sbase25/android_kernel_samsung_sm7225` | `lineage-24.0` |
| `frameworks/base` | `Sbase25/android_frameworks_base` | `lineage-24.0` |
| `frameworks/opt/telephony` | `Sbase25/android_frameworks_opt_telephony` | `lineage-24.0` |
| `hardware/samsung` | `Sbase25/android_hardware_samsung` | `lineage-24.0` |
| `hardware/lineage/interfaces` | `Sbase25/android_hardware_lineage_interfaces` | `overgrowth-lineage-24.0` |
| `hardware/qcom-caf/sm8250/display` | `Sbase25/android_hardware_qcom_display` | `overgrowth-lineage-24.0-caf-sm8250` |
| `packages/modules/Connectivity` | `Sbase25/android_packages_modules_Connectivity` | `overgrowth-lineage-24.0` |
| `vendor/apn` | `Sbase25/android_vendor_apn` | `lineage-24.0` |

The vendor blobs come from the SM-A526B stock firmware, see `extract-files.py` in the common tree.

## Patches

Small changes in projects without a fork. Apply them from the root of the source tree:

```bash
for p in build/soong cts development packages/apps/Aperture packages/modules/Nfc system/core system/zygote; do
    git -C "$p" apply "$PWD/device/samsung/a52xq/patches/$(echo "$p" | tr / _).patch"
done
```
