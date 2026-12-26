LOCAL_PATH := device/acer/t482l

# Acer One 8 T4-82L (Android 10 / LineageOS 17.1) device configuration.
$(call inherit-product, frameworks/native/build/tablet-7in-xhdpi-2048-dalvik-heap.mk)
$(call inherit-product, vendor/acer/t482l/AcerOne8T482L-vendor.mk)

PRODUCT_CHARACTERISTICS := tablet
PRODUCT_AAPT_CONFIG := normal large xlarge
PRODUCT_AAPT_PREF_CONFIG := hdpi

# fstab: first-stage mount (ramdisk) + vendor copy (mount_all / swapon_all).
# NOTE: do not also extract vendor/etc/fstab.* in proprietary-files.txt.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt6761:root/fstab.mt6761 \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt6761:root/fstab.mt8766 \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt6761:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt6761 \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt6761:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt8766 \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt6761:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6761 \
    $(LOCAL_PATH)/rootdir/etc/fstab.mt6761:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt8766 \
    $(LOCAL_PATH)/rootdir/etc/init.t482l.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.t482l.rc

# All HALs (audio 5.0, keymaster 3.0, health 2.0, graphics, power, ...) come from the stock vendor blobs.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
# Fastbootd
PRODUCT_PACKAGES += fastbootd