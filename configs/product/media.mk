#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# 由 common/common.mk 拆分而来。

# Audio
AUDIO_HAL_DIR := hardware/qcom-caf/sm8750/audio/primary-hal

PRODUCT_PACKAGES += \
    audioadsprpcd \
    audio.primary.default \
    audio.r_submix.default \
    audio.usb.default \
    libaudiocorehal.default \
    libaudiohalvendorextn \
    qtiaudiohalvendorextn

PRODUCT_PACKAGES += \
    libaudiochargerlistener \
    libaudiopreprocessing \
    libaudioserviceexampleimpl \
    libbatterylistener \
    libbundleaidl \
    libcustomva_intf \
    libldnhncr \
    libdownmixaidl \
    libdynproc \
    libdynamicsprocessingaidl \
    libeffectproxy \
    libhfp_pal \
    libhotword_intf \
    libfmpal \
    libloudnessenhanceraidl \
    libreverbaidl \
    libreverbwrapper \
    libsoundtriggerhal.qti \
    libvisualizeraidl \
    libvui_intf

PRODUCT_PACKAGES += \
    libaudioutils_shim \
    libalsautilsv2.vendor \
    libtinyalsav2.vendor \
    libmediautils_vendor.vendor

PRODUCT_COPY_FILES += \
    device/xiaomi/miro/common/configs/audio/audio_module_config_primary.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/audio_module_config_primary.xml \
    device/xiaomi/miro/common/configs/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_ODM)/etc/audio_policy_configuration.xml \
    device/xiaomi/miro/common/configs/audio/audio_policy_engine_default_stream_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_engine_default_stream_volumes.xml \
    device/xiaomi/miro/common/configs/audio/audio_policy_engine_product_strategies.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_engine_product_strategies.xml \
    device/xiaomi/miro/common/configs/audio/audio_policy_engine_stream_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_engine_stream_volumes.xml

PRODUCT_COPY_FILES += \
    frameworks/av/services/audiopolicy/config/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/r_submix_audio_policy_configuration.xml \
    frameworks/native/data/etc/android.hardware.audio.low_latency.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.audio.low_latency.xml \
    frameworks/native/data/etc/android.hardware.audio.pro.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.audio.pro.xml \
    frameworks/native/data/etc/android.software.midi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.midi.xml

# Bluetooth
PRODUCT_PACKAGES += \
    lib_bt_bundle \
    lib_bt_aptx \
    lib_bt_ble
    
PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
	frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml
	
# Bluetooth audio is provided by stock QTI/Xiaomi AIDL v4 prebuilts. The
# AOSP legacy audio.bluetooth.default module is unused by the stock AIDL audio
# core route and brings in source-side V5 bluetooth audio dependencies.
PRODUCT_PACKAGES -= \
audio.bluetooth.default

# DRM
PRODUCT_PACKAGES += \
    android.hardware.drm-service.clearkey

# Media
PRODUCT_COPY_FILES += \
	$(AUDIO_HAL_DIR)/configs/common/codec2/media_codecs_c2_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_c2_audio.xml \
	$(AUDIO_HAL_DIR)/configs/common/codec2/service/1.0/c2audio.vendor.base-arm64.policy:$(TARGET_COPY_OUT_VENDOR)/etc/seccomp_policy/c2audio.vendor.base-arm64.policy \
	$(AUDIO_HAL_DIR)/configs/common/codec2/service/1.0/c2audio.vendor.ext-arm64.policy:$(TARGET_COPY_OUT_VENDOR)/etc/seccomp_policy/c2audio.vendor.ext-arm64.policy

# Memtrack
PRODUCT_PACKAGES += \
    vendor.qti.hardware.memtrack-service
