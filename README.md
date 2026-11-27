# android_device_xiaomi_miro

Redmi K80 Pro / POCO F7 Ultra（`miro`，SM8750 / `sun`）的 LineageOS 24（Android 17）
设备树。

本仓库是 [sulthonuladib/android_device_xiaomi_miro](https://github.com/sulthonuladib/android_device_xiaomi_miro)
的 fork，保留了原作者的全部提交历史。

---

## 来源与致谢

本设备树建立在以下项目之上：

| 项目 | 来源 | 作者 |
|---|---|---|
| miro 设备树 | [sulthonuladib/android_device_xiaomi_miro](https://github.com/sulthonuladib/android_device_xiaomi_miro)（`cnb` 分支） | **Sulthonul Adib** |
| sm8750-common（已并入 `common/`） | [sulthonuladib/android_device_xiaomi_sm8750-common](https://github.com/sulthonuladib/android_device_xiaomi_sm8750-common)（`cnb` 分支） | **Crisp**（创建）、Sulthonul Adib（miro 适配） |
| vendor blobs | [sulthonuladib/proprietary_vendor_xiaomi_miro](https://github.com/sulthonuladib/proprietary_vendor_xiaomi_miro) | Sulthonul Adib |
| vendor blobs（common） | [sulthonuladib/proprietary_vendor_xiaomi_sm8750-common](https://github.com/sulthonuladib/proprietary_vendor_xiaomi_sm8750-common) | Sulthonul Adib |

`common/` 目录由 `device/xiaomi/sm8750-common` 整体并入，其原始提交历史未随目录
迁移，特此在文档中明确致谢 **Crisp** 的 sm8750-common 创建工作。

构建方法论还参考了以下同平台项目：

- [lrqtech/android_device_xiaomi_warsaw_lineage24](https://github.com/lrqtech/android_device_xiaomi_warsaw_lineage24)
  —— Redmi K90 Ultra 的 LineageOS 24 设备树，`configs/` 分文件结构与 VINTF/sepolicy
  组织方式参考自它。
- [crdroidandroid/android_device_xiaomi_onyx](https://github.com/crdroidandroid/android_device_xiaomi_onyx)
  —— POCO F7 的 crDroid A17 设备树，UDFPS 与 HAL 接口参考。
- [LineageOS/android_device_oneplus_sm8750-common](https://github.com/LineageOS/android_device_oneplus_sm8750-common)
  —— 官方 SM8750 common，`avb_keys` 的移除依据来自它的 2026-10 修复。

## 当前基线

| 项 | 值 |
|---|---|
| ROM | LineageOS 24.0（Android 17） |
| 底包 | HyperOS 4 `OS4.0.3.0.XOMCNXM`（国行，2026-11-06） |
| 内核 | `6.6.118-android15-8-gf72a02f47f4b-abogki551678766-4k` |
| KMI | `android15-6.6` |
| Security patch | `2026-10-01` |
| super | `11811160064`（11 GiB） |
| anti-rollback | 1 |

内核产物（预编译 kernel、dtbo、dtb、modules）不在本仓库，见
`device/xiaomi/miro-kernel`，由 `extract-kernel-artifacts.sh` 从原厂固件重建。

## 相对上游的改动

1. **单树化**：`device/xiaomi/sm8750-common`（147 个文件）并入 `common/`，
   `BoardConfig.mk`、`device.mk`、`Android.bp`、`vendor` 侧的 namespace 同步更新。
2. **BoardConfig 拆分**：按功能拆到 `configs/`（platform、ota、boot、partitions、
   filesystem、security、avb、recovery、vintf、wifi、radio、sepolicy、display、
   kernel、properties）。
3. **product 层拆分**：原 `common/common.mk`（422 行）按功能域拆到
   `configs/product/`（platform、ota、media、connectivity、peripherals、rootdir、
   overlay、display）。
4. **配置文件独立**：VINTF 移到 `vintf/`，sepolicy 建立 vendor/odm/
   system_ext{public,private}/product{public,private} 六域。
5. **对齐 HyperOS 4**：SPL 改 `2026-10-01`（1790812800）、
   `swinfo/mtdoops/bootmonitor.fingerprint` 改原厂格式
   `miro:15/OS4.0.2.1.XOMCN:user`、`protected_vm.supported` 改 `true`、
   移除 `avb_keys` 与 `BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT`、内核产物整体
   替换为 OS4 版本。

## 提取产物（构建前必做）

以下两个目录是**生成产物，不入库**：

| 路径 | 内容 | 生成方式 |
|---|---|---|
| `device/xiaomi/miro-kernel/` | kernel、dtbo.img、dtb、vendor_dlkm/system_dlkm/vendor_ramdisk 模块 | `extract-kernel-artifacts.sh` |
| `vendor/xiaomi/{miro,sm8750-common}/` | vendor blobs（约 4.3 GB） | `extract-vendor-blobs.sh` |

生成工具在独立仓库：[unnamed42/android_vendor_blobs_miro](https://github.com/unnamed42/android_vendor_blobs_miro)

```bash
git clone https://github.com/unnamed42/android_vendor_blobs_miro
cd android_vendor_blobs_miro
export LINEAGE_ROOT=/path/to/lineage

# 内核产物
./extract-kernel-artifacts.sh <miro_images_OS4.0.3.0.XOMCNXM_*.tgz>

# vendor blobs（dump_dir 是解包后的固件目录）
./extract-vendor-blobs.sh <dump_dir>
```

> ⚠️ `repo sync --prune` 会删除这两个未受 manifest 管理的目录，需要重新生成。

## 构建

本设备树依赖 LineageOS 24 源码树，通过 `local_manifests` 引用：

```bash
repo init -u https://github.com/LineageOS/android -b lineage-24.0
repo sync
source build/envsetup.sh
lunch lineage_miro-cp2a-userdebug
m -j8 bacon
```

## 许可证

Apache-2.0，见 [LICENSE](LICENSE)。各源文件的 SPDX 标识保留原样。
