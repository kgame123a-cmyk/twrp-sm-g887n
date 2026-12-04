#
# Product Makefile for Samsung SM-G887N (a8sqlte)
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# Inherit TWRP common configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Device identifier
PRODUCT_DEVICE := a8sqlte
PRODUCT_NAME := twrp_a8sqlte
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G887N
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

# Use stock-like properties for decryption compatibility
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.keystore=sdm710 \
    ro.hardware.gatekeeper=sdm710 \
    ro.crypto.volume.filenames_mode=aes-256-cts
