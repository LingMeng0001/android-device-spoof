#!/system/bin/sh
MODDIR=${0%/*}
ORIG_MODEL=NX729J
ORIG_DEVICE=NX729J
ORIG_NAME=NX729J
ORIG_BRAND=nubia
ORIG_MANUFACTURER=nubia
ORIG_FP=nubia/NX729J/NX729J:15/AQ3A.240812.002/20260113.122818:user/release-keys
RESETPROP=/data/adb/ksu/bin/resetprop
if [ ! -x "$RESETPROP" ]; then
    RESETPROP=resetprop
fi
sp() {
    "$RESETPROP" -n "$1" "$2" 2>/dev/null
}
sp ro.product.model "$ORIG_MODEL"
sp ro.product.device "$ORIG_DEVICE"
sp ro.product.name "$ORIG_NAME"
sp ro.product.system.model "$ORIG_MODEL"
sp ro.product.system.device "$ORIG_DEVICE"
sp ro.product.system.name "$ORIG_NAME"
sp ro.product.system_ext.model "$ORIG_MODEL"
sp ro.product.system_ext.device "$ORIG_DEVICE"
sp ro.product.system_ext.name "$ORIG_NAME"
sp ro.product.odm.model "$ORIG_MODEL"
sp ro.product.odm.device "$ORIG_DEVICE"
sp ro.product.odm.name "$ORIG_NAME"
sp ro.product.vendor.model "$ORIG_MODEL"
sp ro.product.vendor.device "$ORIG_DEVICE"
sp ro.product.vendor.name "$ORIG_NAME"
sp ro.product.vendor_dlkm.model "$ORIG_MODEL"
sp ro.product.vendor_dlkm.device "$ORIG_DEVICE"
sp ro.product.vendor_dlkm.name "$ORIG_NAME"
sp ro.product.system_dlkm.model "$ORIG_MODEL"
sp ro.product.system_dlkm.device "$ORIG_DEVICE"
sp ro.product.system_dlkm.name "$ORIG_NAME"
sp ro.product.bootimage.model "$ORIG_MODEL"
sp ro.product.bootimage.device "$ORIG_DEVICE"
sp ro.product.bootimage.name "$ORIG_NAME"
sp ro.product.brand "$ORIG_BRAND"
sp ro.product.manufacturer "$ORIG_MANUFACTURER"
sp ro.build.fingerprint "$ORIG_FP"
sp ro.product.build.fingerprint "$ORIG_FP"
rm -f /data/local/tmp/rm11gs_spoof.log 2>/dev/null
rm -rf /data/adb/modules/rm11gs_spoof 2>/dev/null
rm -rf /data/local/tmp/rm11gs_spoof* 2>/dev/null
rm -rf /dev/tmp/mods 2>/dev/null
am force-stop com.tencent.tmgp.pubgmhd 2>/dev/null
exit 0
