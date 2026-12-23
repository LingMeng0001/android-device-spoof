#!/system/bin/sh
MODDIR=${0%/*}
if [ -f "$MODDIR/spoof.conf" ]; then . "$MODDIR/spoof.conf"; fi
[ -z "$SPOOF_BRAND" ] && SPOOF_BRAND=nubia
[ -z "$SPOOF_MANUFACTURER" ] && SPOOF_MANUFACTURER=nubia
[ -z "$SPOOF_MODEL" ] && SPOOF_MODEL=NX809J
[ -z "$SPOOF_DEVICE" ] && SPOOF_DEVICE=NX809J
[ -z "$SPOOF_NAME" ] && SPOOF_NAME=NX809J
[ -z "$SPOOF_FP" ] && SPOOF_FP=nubia/NX809J/NX809J:15/AQ3A.240812.002/20260113.122818:user/release-keys
[ -z "$SPOOF_DISPLAY" ] && SPOOF_DISPLAY=RedMagicOS10.0.12
[ -z "$SPOOF_ZTENAME" ] && SPOOF_ZTENAME='红魔11Pro+ GOLDEN SAGA'
[ -z "$SPOOF_ZTEMODEL" ] && SPOOF_ZTEMODEL=NX809S_V1ATMB
RESETPROP=/data/adb/ksu/bin/resetprop
[ ! -x "$RESETPROP" ] && RESETPROP=resetprop
sp() { "$RESETPROP" -n "$1" "$2" 2>/dev/null; }
sleep 5
sp ro.product.brand "$SPOOF_BRAND"
sp ro.product.manufacturer "$SPOOF_MANUFACTURER"
sp ro.product.model "$SPOOF_MODEL"
sp ro.product.device "$SPOOF_DEVICE"
sp ro.product.name "$SPOOF_NAME"
for p in system system_ext odm product vendor vendor_dlkm system_dlkm bootimage; do
  sp "ro.product.$p.model" "$SPOOF_MODEL"
  sp "ro.product.$p.device" "$SPOOF_DEVICE"
  sp "ro.product.$p.name" "$SPOOF_NAME"
  sp "ro.product.$p.brand" "$SPOOF_BRAND"
  sp "ro.product.$p.manufacturer" "$SPOOF_MANUFACTURER"
done
sp ro.build.fingerprint "$SPOOF_FP"
sp ro.product.build.fingerprint "$SPOOF_FP"
sp ro.system.build.fingerprint "$SPOOF_FP"
sp ro.vendor.build.fingerprint "$SPOOF_FP"
sp ro.odm.build.fingerprint "$SPOOF_FP"
sp ro.system_ext.build.fingerprint "$SPOOF_FP"
sp ro.system_dlkm.build.fingerprint "$SPOOF_FP"
sp ro.vendor_dlkm.build.fingerprint "$SPOOF_FP"
sp ro.bootimage.build.fingerprint "$SPOOF_FP"
sp ro.build.display.id "$SPOOF_DISPLAY"
sp ro.system.build.id "$SPOOF_DISPLAY"
sp ro.build.version.incremental "$SPOOF_DISPLAY"
sp ro.vendor.product.ztename "$SPOOF_ZTENAME"
sp ro.vendor.product.ztemodel "$SPOOF_ZTEMODEL"
echo "[$(date)] rm11gs_spoof applied: model=$(getprop ro.product.model)" >> /data/local/tmp/rm11gs_spoof.log
