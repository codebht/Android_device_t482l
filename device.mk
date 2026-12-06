# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
LOCAL_PATH := device/acer/AcerOne8T482L

# Vendor blobs
$(call inherit-product, vendor/acer/AcerOne8T482L/AcerOne8T482L-vendor.mk)

# Enable updating of APEXes
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# Fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Health
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-impl.recovery \
    android.hardware.health@2.1-service

# Overlays
PRODUCT_ENFORCE_RRO_TARGETS := *

# Partitions
PRODUCT_BUILD_SUPER_PARTITION := false
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Product characteristics
PRODUCT_CHARACTERISTICS := tablet

# Keymaster
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service

# Configstore
PRODUCT_PACKAGES += \
    android.hardware.configstore@1.0-service \
    android.hardware.configstore@1.1-service

# Gatekeeper
PRODUCT_PACKAGES += \
    android.hardware.gatekeeper@1.0-impl \
    android.hardware.gatekeeper@1.0-service

# Rootdir
PRODUCT_PACKAGES += \
    init.items.rc \
    meta_init.modem.rc \
    init.project.rc \
    multi_init.rc \
    init.sensor_1_0.rc \
    init.apps.rc \
    meta_init.project.rc \
    init.aee.rc \
    factory_init.items.rc \
    meta_init.connectivity.rc \
    init.mt6761.rc \
    factory_init.connectivity.rc \
    init.connectivity.rc \
    factory_init.rc \
    init.ago.rc \
    init.mt6761.usb.rc \
    init.modem.rc \
    factory_init.project.rc \
    meta_init.rc \
    init.rc \
    ueventd.rc

# Fstab
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt8766:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt8766 \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt8766:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt6761

TARGET_RECOVERY_DEVICE_MODULES += \
    libpuresoftkeymasterdevice \
    libkeymaster4support

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 29

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit proprietary files
$(call inherit-product, vendor/acer/AcerOne8T482L/AcerOne8T482L-vendor.mk)