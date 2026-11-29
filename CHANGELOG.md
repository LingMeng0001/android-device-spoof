# Changelog

本项目所有重要变更记录于此。格式基于 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)。

## [v1.0] - 2026-11-29

### 新增
- 开源初版发布
- `resetprop` 内存属性伪装：`ro.product.model` / `device` / `name`
- `post-fs-data.sh` 开机早期写入 + 自动备份真实值
- `service.sh` 启动完成后补写，防 init 覆盖
- `uninstall.sh` 基于备份动态还原，**不硬编码任何机型**
- `spoof.conf` 配置化伪装目标
- 日志轮转（64KB 上限）

### 与完整版差异

| 能力 | v1.0（开源） | 完整版 |
|---|:---:|:---:|
| 核心 3 属性 | ✅ | ✅ |
| 8 分区副本 | ❌ | ✅ |
| 指纹同步 | ❌ | ✅ |
| 多机型预设 | ❌ | ✅ |
| 卸载动态还原 | ✅ | ✅ |

### 环境说明

| 项目 | 值 |
|---|---|
| 开发基准 | 红魔 8S Pro+ (NX729J) |
| Root 环境 | KernelSU LKM 模式（内核漏洞提权获取的临时 Root） |
| 内核 | Linux 5.15.167-android13 |
| Android | 15 |
| 永久性 Root 管理器 | **未测试** |
| 荣耀 HONOR 系列 | ❌ 暂不支持 |
