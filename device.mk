#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
$(call inherit-product, vendor/xiaomi/haotian-miuicamera/haotian-miuicamera-vendor.mk)

# Camera
$(call soong_config_set_bool,camera,override_format_from_reserved,true)

# Hypsys_vendor (sm8750-common ships stock hypsys_vendor + vendor.xiaomi.hardware.misys.common.xml;
# avoid duplicate VINTF manifest registration for vendor.xiaomi.hardware.misys.common)
# PRODUCT_PACKAGES += \
#     vendor.xiaomi.hardware.misys-service

# MiuiCamera audio shared library (declared by the patched APK's uses-library)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/miuicamera-audio.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/miuicamera-audio.jar \
    $(LOCAL_PATH)/prebuilts/miuicamera-audio.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/miuicamera-audio.xml

# Public libraries
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-xiaomi.txt

# Priv-app & default runtime permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml \
    $(LOCAL_PATH)/configs/default-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/default-permissions/default-permissions-miuicamera.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Sysconfig
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/miuicamera-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-allowlist.xml
