#!/system/bin/sh
MODDIR=${0%/*}
sleep 10

# Run script
write() {
	# idk
	[[ ! -f "$1" ]] && return 1
	
	# Make the file writable 
	chmod +w "$1" 2> /dev/null

	# Eliminate errors 
	if ! echo "$2" > "$1" 2> /dev/null
	then
		echo "Failed: $1 → $2"
		return 1
	fi
}

sleep 1

mount -o remount, rw /dev
mount -o remount, rw /system
mount -o remount, rw /sys
mount -o remount, rw /proc
mount -o remount, rw /vendor
mount -o remount, rw /vendor_dlkm

#improve sampling rate and touch screen
echo "1" > /sys/devices/platform/goodix_ts.0/goodix_ts_report_rate
echo "1" > /sys/kernel/tracing/events/block/block_touch_buffer/enable
echo "state:enabled" > /sys/devices/platform/goodix_ts.0/goodix_ts_double_tap
echo "state:enabled" > /sys/devices/platform/goodix_ts.0/goodix_ts_aod
echo "state:enabled" > /sys/devices/platform/goodix_ts.0/goodix_ts_fod
echo "state:enabled" > /sys/devices/platform/goodix_ts.0/goodix_ts_esd_info
echo "1" > /sys/devices/platform/goodix_ts.0/gesture/enable
echo "1" > /sys/devices/platform/goodix_ts.0/gesture/type
echo "1" > /sys/touchpanel/double_tap
echo "1" > /sys/devices/virtual/touch/touch_dev/bump_sample_rate
echo "1" > /sys/devices/virtual/touch/touch_dev/clicktouch_raw
echo "1" > /sys/devices/virtual/touch/touch_dev/enable_touch_delta
echo "1" > /sys/devices/virtual/touch/touch_dev/enable_touch_raw
echo "1" > /sys/devices/virtual/touch/touch_dev/fod_press_status
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_downthd
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_dump
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_islandthd
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_movethd
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_noisefilter
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_smooth
echo "1" > /sys/devices/virtual/touch/touch_dev/touch_thp_upthd
echo "1" > /sys/devices/virtual/touch/touch_dev/resolution_factor
echo "Y" > /sys/module/wacom/parameters/touch_arbitration
echo "Y" > /sys/module/d8g_helper/parameters/touch_boost
echo "Y" > /sys/module/d8g_helper/parameters/touch_boost_cpu
echo "Y" > /sys/module/d8g_helper/parameters/touch_boost_mode
echo "Y" > /sys/module/d8g_helper/parameters/touch_boost_qos
echo "1" > /dev/xiaomi-touch

#improve 120hz display
chown root:everybody /system/lib64/libSurfaceFlingerProp.so
chown root:everybody /system/lib/libinputflinger.so
chown root:everybody /vendor/lib/libTouchInputVM.so
chown root:everybody /vendor/lib/sensors.touch.detect.so
chown root:everybody /vendor/lib/vendor.xiaomi.hw.touchfeature@1.0.so
chown root:everybody /vendor/lib64/vendor.xiaomi.hw.touchfeature@1.0.so
chown root:everybody /vendor/lib/vendor.xiaomi.sensor.citsensorservice@1.1.so
chown root:everybody /vendor/lib/vendor.xiaomi.sensor.citsensorservice@2.0.so
chown root:everybody /vendor_dlkm/lib/modules/xiaomi_touch.ko
chown root:everybody /vendor_dlkm/lib/modules/goodix_core.ko
chown root:everybody /sys/devices/virtual/touch/touch_dev/touch_thp_cmd
chown root:everybody /sys/devices/virtual/touch/touch_dev/touch_vendor
chown root:everybody /sys/devices/virtual/touch/touch_dev/prox_sensor
chown root:everybody /sys/devices/virtual/touch/touch_dev/palm_sensor

strings /system/lib/libinputflinger.so | grep -iE '(^touch\.|[ ][ ]touch\.)'| sed -e 's/^[ \t]*//' | sort -n | uniq

strings /system/lib64/libSurfaceFlingerProp.so | grep -iE '(^touch\.|[ ][ ]touch\.)'| sed -e 's/^[ \t]*//' | sort -n | uniq

#improve touch setprops
setprop persist.device_config.input_native_boot.palm_rejection_enabled 1
setprop debug.hwui.disable_vsync true
setprop ro.vendor.touchfeature.type 3
setprop com.qc.hardware 1
setprop debug.qc.hardware true
setprop debug.qctwa.preservebuf 1
setprop debug.qctwa.statusbar 1
setprop ro.vendor.touchfeature.gamemode.enable true
setprop persist.dev.pm.dyn_samplingrate 1
setprop ro.product.multi_touch_enabled true
setprop ro.product.max_num_touch 10
setprop debug.egl.hw 1
setprop video.accelerate.hw 1
setprop view.scroll_friction 0

exit 0