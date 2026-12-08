#
# Copyright (C) 2018-2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from tama-common
-include device/sony/tama-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/akatsuki

# Assert
TARGET_OTA_ASSERT_DEVICE := H8416,H9493,H9436,akatsuki,akatsuki_dual

# Display: 400 dpi, the same physical UI size as the XA2 at 320 and the XZ2C at 360 (about
# 0.75 x ppi; this 6.0" 2880x1440 panel is ~537 ppi). Stock is 560.
TARGET_SCREEN_DENSITY := 400

# Kernel
TARGET_KERNEL_CONFIG := tama_akatsuki_defconfig

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Partitions
# Reserve space for data encryption (44712771584-16384)
BOARD_USERDATAIMAGE_PARTITION_SIZE := 44712755200

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Treble
BOARD_VNDK_RUNTIME_DISABLE := true

# Inherit from the proprietary version
-include vendor/sony/akatsuki/BoardConfigVendor.mk

# Recovery at the stock density bucket (stock 560 dpi: xxxhdpi, over tama-common's xxhdpi)
TARGET_RECOVERY_DENSITY := xxxhdpi
