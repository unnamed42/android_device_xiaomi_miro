#
# Property overlays
#
TARGET_SYSTEM_PROP += $(COMMON_PATH)/configs/properties/system.prop
TARGET_SYSTEM_EXT_PROP += $(COMMON_PATH)/configs/properties/system_ext.prop
TARGET_PRODUCT_PROP += $(COMMON_PATH)/configs/properties/product.prop
TARGET_VENDOR_PROP += $(COMMON_PATH)/configs/properties/vendor.prop
TARGET_ODM_PROP += $(COMMON_PATH)/configs/properties/odm.prop
# 设备专有
TARGET_ODM_PROP += $(DEVICE_PATH)/configs/properties/odm.prop
