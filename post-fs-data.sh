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

BAK=/data/adb/device_spoof_backup.conf
if [ ! -f "$BAK" ]; then
    {
        echo "ORIG_MODEL=$(getprop ro.product.model)"
        echo "ORIG_DEVICE=$(getprop ro.product.device)"
        echo "ORIG_NAME=$(getprop ro.product.name)"
    } > "$BAK"
    chmod 600 "$BAK"
fi

"$RP" -n ro.product.model  "$SPOOF_MODEL"  2>/dev/null
"$RP" -n ro.product.device "$SPOOF_DEVICE" 2>/dev/null
"$RP" -n ro.product.name   "$SPOOF_NAME"   2>/dev/null

exit 0
