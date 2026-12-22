#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay \
    WifiResDevice

TARGET_HAS_UDFPS := true
TARGET_HAS_AMOLED := true

# call the common setup
$(call inherit-product, device/samsung/sm7225-common/common.mk)

# call the proprietary setup
$(call inherit-product, vendor/samsung/a52xq/a52xq-vendor.mk)

# Init files
PRODUCT_PACKAGES += \
    init.a52xq.rc

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)
# NFC (Samsung S3NRN4V, stock sec HAL)
PRODUCT_PACKAGES += \
    com.android.nfc_extras \
    NfcNci \
    Tag

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.nfc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.xml \
    frameworks/native/data/etc/android.hardware.nfc.hce.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.hce.xml \
    frameworks/native/data/etc/android.hardware.nfc.hcef.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.hcef.xml \
    frameworks/native/data/etc/android.hardware.nfc.uicc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.uicc.xml \
    frameworks/native/data/etc/android.hardware.nfc.ese.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.ese.xml

# Overgrowth: 4.19 kernel on Android 17
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

# UDFPS
$(call soong_config_set,samsungUdfpsVars,udfps_zorder,0x20000000u)
$(call soong_config_set,surfaceflinger,udfps_lib,//hardware/samsung/fingerprint:libudfps_extension.samsung)
$(call soong_config_set,qtidisplay,udfps,true)

# OTA updates (Settings > System > Updater)
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    lineage.updater.uri=https://raw.githubusercontent.com/Sbase25/android_device_samsung_a52xq/ota/a52xq-release.json

# Camera: expose the GC5035 macro sensor, hidden camera ID 54 (as on a52q)
$(call soong_config_set,samsungCameraVars,extra_ids,54)

# Camera: Quick Settings switch between 16 MP binning and the full 64 MP sensor mode
PRODUCT_PACKAGES += \
    A52Camera64Tile

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/camera/camxoverridesettings.txt:$(TARGET_COPY_OUT_VENDOR)/etc/camera/camxoverridesettings.txt \
    $(LOCAL_PATH)/configs/camera/camxoverridesettings_64mp.txt:$(TARGET_COPY_OUT_VENDOR)/etc/camera/camxoverridesettings_64mp.txt

# Preserve the shared 91-byte list and opt in only the UniCam application.
PRODUCT_SYSTEM_PROPERTIES += vendor.camera.aux.packagelist.extra=app.unicam
