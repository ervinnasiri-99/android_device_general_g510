#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from g510 device
$(call inherit-product, device/general/g510/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := g510
PRODUCT_NAME := lineage_g510
PRODUCT_BRAND := GM
PRODUCT_MODEL := G510
PRODUCT_MANUFACTURER := General Mobile

PRODUCT_GMS_CLIENTID_BASE := android-gm

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="g510-user 12 SP1A.210812.016 1701764073 release-keys" \
    BuildFingerprint=GM/g510/g510:12/SP1A.210812.016/1701764073:user/release-keys
