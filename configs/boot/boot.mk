#
# Boot 镜像（header、cmdline、bootconfig）
#

# Boot image header
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_INIT_ARGS += --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)

# GKI layout
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_IMAGE_NAME := Image

BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_USES_GENERIC_KERNEL_IMAGE := true

# swinfo/mtdoops/bootmonitor 的 fingerprint 用 HyperOS 4 原厂格式
# `设备:API/版本:变体`。LineageOS 的 24.0-... 不符合该格式，会让
# mtdoops/bootmonitor 的崩溃记录机制失效（这是之前无日志 bootloop 的线索之一）。
BOARD_KERNEL_CMDLINE += \
    video=vfb:640x400,bpp=32,memsize=3072000 \
    lz4asm.support=1 \
    swinfo.fingerprint=miro:15/OS4.0.2.1.XOMCN:user \
    mtdoops.fingerprint=miro:15/OS4.0.2.1.XOMCN:user \
    bootmonitor.fingerprint=miro:15/OS4.0.2.1.XOMCN:user

# 原厂（303 与 OS4 一致）为 protected_vm.supported=true，SM8750 支持 protected VM
BOARD_BOOTCONFIG += \
    androidboot.hardware=qcom \
    androidboot.hypervisor.protected_vm.supported=true \
    androidboot.load_modules_parallel=true \
    androidboot.memcg=1 \
    androidboot.vendor.qspa=true \
    androidboot.usbcontroller=a600000.dwc3
