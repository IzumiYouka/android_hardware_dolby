#
# Copyright (C) 2024 IzumiYouka
#
# SPDX-License-Identifier: Apache-2.0
#

# Dolby path
DOLBY_PATH := hardware/dolby

# Soong namespace
PRODUCT_SOONG_NAMESPACES += \
    $(DOLBY_PATH)

# SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += \
    $(DOLBY_PATH)/sepolicy/vendor

# Dolby Atmos UI (settings activity, QS tile, boot receiver)
PRODUCT_PACKAGES += \
    XiaomiDolby

# HIDL vendor service manifest
DEVICE_MANIFEST_FILE += \
    $(DOLBY_PATH)/vendor.dolby.hardware.dms@2.0-service.xml

# libdlbdsservice.so is linked against the VNDK v33 libstagefright_foundation.
# LineageOS ships it as a vendor prebuilt (hardware/lineage/compat).
PRODUCT_PACKAGES += \
    libstagefright_foundation-v33

# Configs
PRODUCT_COPY_FILES += \
    $(DOLBY_PATH)/proprietary/vendor/etc/dolby/dax-default.xml:$(TARGET_COPY_OUT_VENDOR)/etc/dolby/dax-default.xml \
    $(DOLBY_PATH)/proprietary/vendor/etc/init/vendor.dolby.hardware.dms@2.0-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/vendor.dolby.hardware.dms@2.0-service.rc

# Dolby proprietary blobs (64-bit only: the ROM is 64-bit only and the stock
# ROM does not ship a 32-bit dms daemon either).
# Android 14 does not allow ELF files in PRODUCT_COPY_FILES, they are imported
# as prebuilt modules instead (see Android.bp).
PRODUCT_PACKAGES += \
    vendor.dolby.hardware.dms@2.0-service \
    libdapparamstorage \
    libdeccfg \
    libdlbdsservice \
    libdlbpreg \
    vendor.dolby.hardware.dms@2.0 \
    vendor.dolby.hardware.dms@2.0-impl \
    libdlbvol \
    libhwdap \
    libswdap \
    libswgamedap \
    libswvqe

# Dolby properties.
# The DAX version and the dax-default.xml are the stock ones of this device,
# the upstream ones are tuned for other hardware.
# vendor.audio.dolby.ds2.* is intentionally left untouched: the stock ROM keeps
# the DS2 offload path disabled on this SoC.
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.dolby.dax.version=DAX3_3.6.1.6_r1 \
    ro.vendor.audio.dolby.dax.support=true \
    ro.vendor.audio.dolby.surround.enable=true
