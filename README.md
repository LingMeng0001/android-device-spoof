# Device Spoof (Lite)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%208.0%2B-green.svg)]()
[![Root: KernelSU LKM](https://img.shields.io/badge/Root-KernelSU%20LKM-blue.svg)]()
[![Version](https://img.shields.io/badge/Version-v1.0-orange.svg)]()

轻量级 Android 机型伪装模块。通过 `resetprop` 在内存中重写 `ro.product.*` 属性，不写入任何分区，重启后自动还原。

> **本仓库为简化开源版，仅修改 3 个核心属性。** 完整功能版（8 个分区副本 + 指纹同步 + 多机型配置）见 [Releases](../../releases)。

> **安装前需备份原厂参数。** 本模块会改写设备属性，卸载后若不显式还原，`ro.build.display.id` 等值可能残留。
> 建议先运行配套工具 [android-spoof-restore](https://github.com/LingMeng0001/android-spoof-restore) 的 `backup_props.sh`。

---

## 一、功能范围

| 能力 | 本版本 | 说明 |
|---|:---:|---|
| 修改 `ro.product.model` | 支持 | 设备型号，如 `NX809J` |
| 修改 `ro.product.device` | 支持 | 设备代号 |
| 修改 `ro.product.name` | 支持 | 产品名 |
| 修改 8 个分区副本 | 不支持 | system / system_ext / odm / vendor / vendor_dlkm / system_dlkm / bootimage |
| 同步 `ro.build.fingerprint` | 不支持 | 未同步指纹时，部分应用的交叉校验可识别真实机型 |
| 多机型预设 | 不支持 | 仅内置红魔 11 Pro+ 一套配置 |

本版本的属性覆盖面满足基础伪装流程；面对强校验场景（如游戏反作弊）时无法通过，属有意简化。

---

## 二、实现原理

```
开机 → post-fs-data.sh → 备份真实值 → resetprop 改写 3 个属性
     → service.sh      → 等待 5 秒后补写一次，防止 init 覆盖
     → 卸载            → 读取备份还原 → 删除备份
```

整个过程不写入 system / vendor 分区。`resetprop` 仅修改内存中的属性表，重启后所有值恢复为真实状态。

---

## 三、安装

### 前提条件

- KernelSU（LKM 模式）或 Magisk
- Android 8.0+
- 已获取 Root 权限

### 步骤

1. 下载 zip
2. 打开 KernelSU / Magisk 管理器 → 模块 → 从本地安装
3. 选择 zip → 重启设备
4. 验证：`getprop ro.product.model`

### 自定义伪装目标

编辑模块目录下的 `spoof.conf`：

```ini
SPOOF_MODEL=目标型号
SPOOF_DEVICE=目标代号
SPOOF_NAME=目标产品名
SPOOF_FP=目标指纹
```

修改后重启生效。

---

## 四、卸载

在模块管理器中直接卸载，`uninstall.sh` 会执行：

1. 从 `/data/adb/device_spoof_backup.conf` 读取本机真实值
2. 立即写回，无需重启
3. 删除备份文件

备份在安装时动态生成，因此卸载不会将设备还原为其他型号。这一行为对任何设备均成立。

---

## 五、兼容性说明

### 明确支持

| 项目 | 说明 |
|---|---|
| 红魔 / nubia 系列 | 开发基准设备，已在红魔 8S Pro+（NX729J）验证 |
| KernelSU LKM 模式 | 内核漏洞提权获得的临时 Root，开发环境 |
| Android 8.0+ | 属性名与分区结构兼容 |

### 未测试

| 项目 | 说明 |
|---|---|
| Magisk | 永久性 Root 管理器，理论可用（同名 `resetprop` 命令），未实机验证 |
| KernelSU GKI 内核刷入 | 永久性 Root 管理器，未实机验证 |
| APatch | 永久性 Root 管理器，未实机验证 |
| 其他品牌设备 | 各厂商 `ro.product.*` 副本数量不同，部分属性可能写入失败 |

### 暂不支持

| 项目 | 原因 |
|---|---|
| 荣耀（HONOR）系列 | 属性机制差异较大 |
| 非 Android 设备 | 结构不适用 |

---

## 六、风险提示

| 风险 | 说明 |
|---|---|
| 可能违反服务条款 | 游戏、金融类应用通常禁止伪造设备信息，账号存在封禁风险 |
| 属性冲突 | 与其他改写属性的模块（设备指纹伪装、机型解锁等）同时安装可能互相覆盖 |
| 不应修改 `ro.board.platform` | 该属性与 GPU 驱动绑定，修改后会导致黑屏或闪退。本模块不涉及该属性 |

本模块仅供技术研究与学习使用。使用后果由使用者自行承担。

---

## 七、文件结构

```
device_spoof/
├── META-INF/com/google/android/
│   ├── update-binary      # 安装脚本
│   └── update-script      # 标识（#MAGISK）
├── module.prop            # 模块信息
├── spoof.conf             # 伪装目标配置
├── post-fs-data.sh        # 开机早期：备份 + 写入
├── service.sh             # 启动完成：补写 + 日志
└── uninstall.sh           # 卸载：动态还原
```

---

## 八、许可

[MIT](LICENSE) © 2026 LM

---

## 相关项目

| 项目 | 说明 |
|---|---|
| [mem_recycle](https://github.com/LingMeng0001/android-memory-recycle) | 内存回收模块，同属 KernelSU LKM 提权系列 |
