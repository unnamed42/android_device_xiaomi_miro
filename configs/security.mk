#
# Security patch / AVB rollback indexes.
#
# The common tree still carries the OS2.0.107.0 value (2026-02-01). The current
# stock baseline (OS4.0.3.0.XOMCNXM) reports 2026-10-01, so re-state the value
# and every index the common tree derived from it *after* the include
# (Make variables are assigned eagerly).
#
# 值来自 HyperOS 4 OS4.0.3.0.XOMCNXM 的 platform_security_patch.txt（2026-10-01），
# timestamp 取自其 vbmeta_system 的 Rollback Index（1790812800）。
XIAOMI_SM8750_SECURITY_PATCH := 2026-10-01
XIAOMI_SM8750_SECURITY_PATCH_TIMESTAMP := 1790812800

BOOT_SECURITY_PATCH := $(XIAOMI_SM8750_SECURITY_PATCH)
VENDOR_SECURITY_PATCH := $(XIAOMI_SM8750_SECURITY_PATCH)

BOARD_AVB_BOOT_ROLLBACK_INDEX := $(XIAOMI_SM8750_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := $(XIAOMI_SM8750_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(XIAOMI_SM8750_SECURITY_PATCH_TIMESTAMP)
