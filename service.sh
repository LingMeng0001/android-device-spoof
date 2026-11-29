#!/system/bin/sh

MODDIR=${0%/*}

[ -f "$MODDIR/spoof.conf" ] && . "$MODDIR/spoof.conf"

[ -z "$SPOOF_MODEL" ]  && SPOOF_MODEL=NX809J
[ -z "$SPOOF_DEVICE" ] && SPOOF_DEVICE=NX809J
[ -z "$SPOOF_NAME" ]   && SPOOF_NAME=NX809J

if [ -x /data/adb/ksu/bin/resetprop ]; then
    RP=/data/adb/ksu/bin/resetprop
else
    RP=resetprop
fi

sleep 5

"$RP" -n ro.product.model  "$SPOOF_MODEL"  2>/dev/null
"$RP" -n ro.product.device "$SPOOF_DEVICE" 2>/dev/null
"$RP" -n ro.product.name   "$SPOOF_NAME"   2>/dev/null

LOG=/data/local/tmp/device_spoof.log
echo "[$(date '+%Y-%m-%d %H:%M:%S')] applied -> $(getprop ro.product.model)" >> "$LOG" 2>/dev/null

if [ -f "$LOG" ]; then
    SZ=$(wc -c < "$LOG" 2>/dev/null)
    [ -n "$SZ" ] && [ "$SZ" -gt 65536 ] && tail -n 100 "$LOG" > "$LOG.tmp" 2>/dev/null && mv "$LOG.tmp" "$LOG"
fi

exit 0
