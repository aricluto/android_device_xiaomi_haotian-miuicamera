#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
include vendor/xiaomi/haotian-miuicamera/BoardConfigVendor.mk

MIUICAMERA_PATH := device/xiaomi/haotian-miuicamera

# Properties
TARGET_SYSTEM_PROP += $(MIUICAMERA_PATH)/system.prop
TARGET_VENDOR_PROP += $(MIUICAMERA_PATH)/vendor.prop

# Sepolicy
# NOTE(2026-11-23): kept disabled for the permissive bring-up. These rules use
# vendor HAL types (vendor_hal_perf, vendor_hal_dspmanager, vendor_hal_qspmhal,
# hal_camera_default, ...) that our still-empty sepolicy/vendor does not define,
# so including them breaks the policy build. Re-enable together with a real
# vendor policy (see RESUME "sepolicy decision").
# SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/public
# SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/private
# BOARD_VENDOR_SEPOLICY_DIRS += $(MIUICAMERA_PATH)/sepolicy/vendor
