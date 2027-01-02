#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from eqe device
$(call inherit-product, device/motorola/eqe/device.mk)

# Project Infinity X 4.3 build flags (Motorola Edge 50 Pro / SM7550)
INFINITY_MAINTAINER := AK-47
INFINITY_BUILD_TYPE := UNOFFICIAL
WITH_GAPPS := true
TARGET_HAS_UDFPS := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_BOOT_ANIMATION_RES := 1080
SYSTEM_OPTIMIZE_JAVA := true
SYSTEMUI_OPTIMIZE_JAVA := true
BYPASS_CHARGE_SUPPORTED := false
PERF_ANIM_OVERRIDE := false

# Inherit some common Infinity X stuff.
$(call inherit-product, vendor/infinity/config/common_full_phone.mk)

PRODUCT_NAME := infinity_eqe
PRODUCT_DEVICE := eqe
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola edge 50 pro

PRODUCT_GMS_CLIENTID_BASE := android-motorola

# DVY Project identification. These read-only properties make the origin of
# the device integration verifiable from every build that uses this tree.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.dvy.device_integration=DVY_Project \
    ro.dvy.maintainer=Deivy

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="eqe_g-user 15 V1UMS35H.10-67-7-2 477217-2667a release-keys" \
    BuildFingerprint=motorola/eqe_g/eqe:15/V1UMS35H.10-67-7-2/477217-2667a:user/release-keys \
    DeviceProduct=eqe_g

# Signed user build keys
-include vendor/infinity-priv/keys/keys.mk

# Uncomment only when building with packages/apps/SukiSUNova present (KSU+SUSFS build)
# PRODUCT_PACKAGES += \
#     SukiSUNova
