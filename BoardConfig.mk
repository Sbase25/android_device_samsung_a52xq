#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/samsung/a52xq

include device/samsung/sm7225-common/BoardConfigCommon.mk

# Kernel
TARGET_KERNEL_CONFIG        += \
    vendor/samsung/a52xq.config \
    vendor/samsung/overgrowth-ebpf.config \
    vendor/samsung/overgrowth-a17.config \
    vendor/samsung/overgrowth-ksu.config
TARGET_KERNEL_ADDITIONAL_FLAGS += PROJECT_NAME=a52xq KCFLAGS=-Wno-error
BOARD_NAME                  := lito

# Display
TARGET_SCREEN_DENSITY := 384

# OTA assert
TARGET_OTA_ASSERT_DEVICE := a52xq

# Overgrowth: prebuilt mainline apex jars are not dexpreopted on this tree
DISABLE_DEXPREOPT_CHECK := true

# Overgrowth: real super size of SM-A526B (read from the device)
BOARD_SUPER_PARTITION_SIZE := 10013900800
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 10009706496
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 81788928
BOARD_DTBOIMG_PARTITION_SIZE := 8388608
BOARD_CACHEIMAGE_PARTITION_SIZE := 629145600

# UDFPS
TARGET_ADDITIONAL_GRALLOC_10_USAGE_BITS := 0x2000U | 0x400000000LL

# Properties
TARGET_VENDOR_PROP += device/samsung/a52xq/vendor.prop
