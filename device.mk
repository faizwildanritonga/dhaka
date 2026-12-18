#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/realme/dhaka


# Enable Virtual A/B OTA
ENABLE_VIRTUAL_AB := true
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)

# Dynamic Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# A/B OTA postinstall 
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=erofs \
    POSTINSTALL_OPTIONAL_system=true

# OTA / fastbootd packages 
PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload

PRODUCT_PACKAGES_DEBUG += \
    update_engine_client

PRODUCT_PACKAGES += \
    libion.recovery \
    android.hardware.fastboot@1.0-impl-mock \
    android.hardware.fastboot@1.0-impl-mock.recovery \
    fastbootd

# Boot control HAL + health
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service \
    bootctrl.ums9230

PRODUCT_PACKAGES += \
    android.hardware.security.secureclock-V1-ndk \
    android.hardware.security.sharedsecret-V1-ndk

PRODUCT_PACKAGES += \
    android.hardware.gatekeeper-V1-ndk


PRODUCT_PACKAGES += \
    android.hardware.security.keymint-V3-ndk


PRODUCT_PACKAGES += \
    android.system.keystore2


PRODUCT_PACKAGES += \
    libkeymint \
    libtrusty \
    libgatekeeper


# OrangeFox 
OF_MAINTAINER := Massatriof16
OF_SCREEN_H=2400
OF_STATUS_H=100            # Tinggi area status bar/notch dalam piksel (default: 72)
OF_STATUS_INDENT_LEFT=48   # Jarak aman ikon dari tepi kiri
OF_STATUS_INDENT_RIGHT=48  # Jarak aman ikon dari tepi kanan
OF_HIDE_NOTCH=1