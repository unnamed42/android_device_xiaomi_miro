#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/miro
KERNEL_PATH := $(DEVICE_PATH)-kernel
# common/ 里放的是原 sm8750-common 的平台数据（configs/、sepolicy/、rootdir/ 等）
COMMON_PATH := $(DEVICE_PATH)/common

# 平台与架构
include $(DEVICE_PATH)/configs/platform.mk

# A/B OTA
include $(DEVICE_PATH)/configs/ota.mk

# Boot 镜像
include $(DEVICE_PATH)/configs/boot/boot.mk

# 分区与文件系统
include $(DEVICE_PATH)/configs/partitions.mk
include $(DEVICE_PATH)/configs/filesystem.mk

# 安全补丁与 AVB（security 必须在 avb 之前，avb 引用其时间戳）
include $(DEVICE_PATH)/configs/security.mk
include $(DEVICE_PATH)/configs/avb.mk

# Recovery
include $(DEVICE_PATH)/configs/recovery.mk

# VINTF
include $(DEVICE_PATH)/configs/vintf.mk

# WiFi
include $(DEVICE_PATH)/configs/wifi.mk

# Radio / Audio
include $(DEVICE_PATH)/configs/radio.mk

# Sepolicy
include $(DEVICE_PATH)/configs/sepolicy.mk

# 显示
include $(DEVICE_PATH)/configs/display.mk

# 预编译内核
include $(DEVICE_PATH)/configs/kernel.mk

# Properties
include $(DEVICE_PATH)/configs/properties.mk

# 专有 blob 的 BoardConfig
include vendor/xiaomi/sm8750-common/BoardConfigVendor.mk
include vendor/xiaomi/miro/BoardConfigVendor.mk
