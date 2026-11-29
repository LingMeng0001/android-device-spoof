#!/system/bin/sh
# ============================================
# Device Spoof (Lite) - 开源初版
# 卸载时执行
#
# 作用：从备份文件读回原始属性并立即还原，
#      这样不重启也能恢复，避免残留伪装值。
#
# 关键设计：不硬编码任何机型！
#  首次运行时 post-fs-data.sh 已把真实值
#  写入 /data/adb/device_spoof_backup.conf，
#  这里直接读取，所以对任何设备都安全。
# ============================================

BAK=/data/adb/device_spoof_backup.conf

# ---------- 定位 resetprop ----------
if [ -x /data/adb/ksu/bin/resetprop ]; then
    RP=/data/adb/ksu/bin/resetprop
else
    RP=resetprop
fi

# ---------- 有备份则还原 ----------
if [ -f "$BAK" ]; then
    . "$BAK"

    [ -n "$ORIG_MODEL" ]  && "$RP" -n ro.product.model  "$ORIG_MODEL"  2>/dev/null
    [ -n "$ORIG_DEVICE" ] && "$RP" -n ro.product.device "$ORIG_DEVICE" 2>/dev/null
    [ -n "$ORIG_NAME" ]   && "$RP" -n ro.product.name   "$ORIG_NAME"   2>/dev/null

    # 还原后删除备份，避免影响下次安装
    rm -f "$BAK" 2>/dev/null
fi
# 没有备份文件说明模块从未真正生效过（或用户手动删了），
# 此时不做任何写入 —— 重启后属性本来就会回归真实值。

# ---------- 清理日志残留 ----------
rm -f /data/local/tmp/device_spoof.log 2>/dev/null
rm -f /data/local/tmp/device_spoof.log.tmp 2>/dev/null

exit 0