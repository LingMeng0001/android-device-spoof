#!/system/bin/sh

BAK=/data/adb/device_spoof_backup.conf

if [ -x /data/adb/ksu/bin/resetprop ]; then
    RP=/data/adb/ksu/bin/resetprop
else
    RP=resetprop
fi

if [ -f "$BAK" ]; then
    . "$BAK"

    [ -n "$ORIG_MODEL" ]  && "$RP" -n ro.product.model  "$ORIG_MODEL"  2>/dev/null
    [ -n "$ORIG_DEVICE" ] && "$RP" -n ro.product.device "$ORIG_DEVICE" 2>/dev/null
    [ -n "$ORIG_NAME" ]   && "$RP" -n ro.product.name   "$ORIG_NAME"   2>/dev/null

    rm -f "$BAK" 2>/dev/null
fi

rm -f /data/local/tmp/device_spoof.log 2>/dev/null
rm -f /data/local/tmp/device_spoof.log.tmp 2>/dev/null

exit 0
