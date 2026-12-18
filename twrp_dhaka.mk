#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/realme/dhaka

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from dhaka device
$(call inherit-product, device/realme/dhaka/device.mk)

PRODUCT_DEVICE := dhaka
PRODUCT_NAME := twrp_dhaka
PRODUCT_BRAND := realme
PRODUCT_MODEL := dhaka
PRODUCT_MANUFACTURER := realme

