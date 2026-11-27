#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# 平台层（由原 common/common.mk 拆分到 configs/product/）
$(call inherit-product, device/xiaomi/miro/configs/product/platform.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/ota.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/media.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/connectivity.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/peripherals.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/rootdir.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/overlay.mk)
$(call inherit-product, device/xiaomi/miro/configs/product/display.mk)

# 设备层：超声屏下指纹
TARGET_HAS_UDFPS := true

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Vendor blobs
$(call inherit-product, vendor/xiaomi/miro/miro-vendor.mk)

# ---------------------------------------------------------------------------
# TODO(miro): device-specific packages to port from a working SM8750 tree.
#
#   * Framework/SystemUI overlays (rounded corners, status bar height, etc.)
#   * displayconfig (display_id_*.xml) for the 6.67" WQHD+ panel
#   * Touch feature app (Xiaomi touchfeature / edge suppression)
#   * Vibrator HAL wrapper for /sys/class/qcom-haptics (QTI haptics)
#
# See docs/build-cnb.md for the bring-up checklist.
# ---------------------------------------------------------------------------
