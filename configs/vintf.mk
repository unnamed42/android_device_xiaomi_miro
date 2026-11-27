#
# VINTF
#
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := \
    $(COMMON_PATH)/configs/vintf/compatibility_matrix.xiaomi.xml \
    hardware/qcom-caf/common/vendor_framework_compatibility_matrix.xml

DEVICE_MATRIX_FILE := \
    $(COMMON_PATH)/configs/vintf/compatibility_matrix.xml \
    hardware/qcom-caf/common/compatibility_matrix_aidl.xml

DEVICE_MANIFEST_SKUS := sun
DEVICE_MANIFEST_SUN_FILES := \
    $(COMMON_PATH)/configs/vintf/manifest_xiaomi.xml \
    $(COMMON_PATH)/configs/vintf/manifest_sun.xml
