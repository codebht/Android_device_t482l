$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/lineage/config/common_mini_tablet_wifionly.mk)
$(call inherit-product, device/acer/t482l/device.mk)

PRODUCT_SOONG_NAMESPACES += vendor/acer/t482l

PRODUCT_NAME := lineage_t482l
PRODUCT_DEVICE := t482l
PRODUCT_BRAND := Acer
PRODUCT_MODEL := Acer One 8 T4-82L
PRODUCT_MANUFACTURER := Acer
PRODUCT_SHIPPING_API_LEVEL := 29
PRODUCT_GMS_CLIENTID_BASE := android-acer
PRODUCT_RESTRICT_VENDOR_FILES := false
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Maintainer info
LINEAGE_MAINTAINER := codebht
PRODUCT_SYSTEM_PROPERTIES += \
    ro.lineage.maintainer=codebht
PRODUCT_EXTRA_VNDK_VERSIONS := 29
