#!/system/bin/sh
# ============================================
# Device Spoof (Lite) - 开源初版
# 系统启动完成后执行（service 阶段）
#
# 作用：开机完成后补写一次属性
#      防止被某些系统服务在启动过程中覆盖
#
# 不写分区，重启后自动还原
# ============================================

MODDIR=${0%/*}

# ---------- 加载配置 ----------
[ -f "$MODDIR/spoof.conf" ] && . "$MODDIR/spoof.conf"

[ -z "$SPOOF_MODEL" ]  && SPOOF_MODEL=NX809J
[ -z "$SPOOF_DEVICE" ] && SPOOF_DEVICE=NX809J
[ -z "$SPOOF_NAME" ]   && SPOOF_NAME=NX809J

# ---------- 定位 resetprop ----------
if [ -x /data/adb/ksu/bin/resetprop ]; then
    RP=/data/adb/ksu/bin/resetprop
else
    RP=resetprop
fi

# ---------- 等属性服务稳定 ----------
# 太早写入会被 init 覆盖，5 秒是经验值
sleep 5

# ---------- 补写属性 ----------
"$RP" -n ro.product.model  "$SPOOF_MODEL"  2>/dev/null
"$RP" -n ro.product.device "$SPOOF_DEVICE" 2>/dev/null
"$RP" -n ro.product.name   "$SPOOF_NAME"   2>/dev/null

# ---------- 记录日志 ----------
# 只写 /data/local/tmp，不碰任何分区
LOG=/data/local/tmp/device_spoof.log
echo "[$(date '+%Y-%m-%d %H:%M:%S')] applied -> $(getprop ro.product.model)" >> "$LOG" 2>/dev/null

# 日志超过 64KB 就截断，避免无限增长
if [ -f "$LOG" ]; then
    SZ=$(wc -c < "$LOG" 2>/dev/null)
    [ -n "$SZ" ] && [ "$SZ" -gt 65536 ] && tail -n 100 "$LOG" > "$LOG.tmp" 2>/dev/null && mv "$LOG.tmp" "$LOG"
fi

exit 0