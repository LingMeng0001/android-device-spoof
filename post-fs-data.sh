#!/system/bin/sh
# ============================================
# Device Spoof (Lite) - 开源初版
# 开机早期执行（post-fs-data 阶段）
#
# 原理：resetprop 直接改写内存中的属性值
#     不写任何分区，重启后完全还原
#
# 本初版仅修改 3 个核心属性：
#   ro.product.model / device / name
# 完整版会覆盖 8 个分区副本 + 指纹同步
# ============================================

MODDIR=${0%/*}

# ---------- 加载配置 ----------
[ -f "$MODDIR/spoof.conf" ] && . "$MODDIR/spoof.conf"

# 兜底默认值
[ -z "$SPOOF_MODEL" ]  && SPOOF_MODEL=NX809J
[ -z "$SPOOF_DEVICE" ] && SPOOF_DEVICE=NX809J
[ -z "$SPOOF_NAME" ]   && SPOOF_NAME=NX809J

# ---------- 定位 resetprop ----------
# KernelSU 自带路径优先，其次走 PATH
if [ -x /data/adb/ksu/bin/resetprop ]; then
    RP=/data/adb/ksu/bin/resetprop
else
    RP=resetprop
fi

# ---------- 首次运行：备份原始值 ----------
# 卸载时据此动态还原，避免硬编码污染他人设备
BAK=/data/adb/device_spoof_backup.conf
if [ ! -f "$BAK" ]; then
    {
        echo "ORIG_MODEL=$(getprop ro.product.model)"
        echo "ORIG_DEVICE=$(getprop ro.product.device)"
        echo "ORIG_NAME=$(getprop ro.product.name)"
    } > "$BAK"
    chmod 600 "$BAK"
fi

# ---------- 应用伪装 ----------
"$RP" -n ro.product.model  "$SPOOF_MODEL"  2>/dev/null
"$RP" -n ro.product.device "$SPOOF_DEVICE" 2>/dev/null
"$RP" -n ro.product.name   "$SPOOF_NAME"   2>/dev/null

exit 0