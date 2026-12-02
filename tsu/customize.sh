if [ "$KSU" ]; then
    ui_print "- KSU: $KSU_KERNEL_VER_CODE │ $KSU_VER_CODE"
    bin_dir="/data/adb/ksu/bin"
    [ -f "$bin_dir/tsu" ] && rm -f "$bin_dir/tsu"
elif [ "$APATCH" ]; then
    bin_dir="/data/adb/ap/bin"
fi
if [ "$bin_dir" ] && [ -d "$bin_dir" ]; then
    cp -f "$MODPATH/system/bin/tsu" "$bin_dir/tsu"
    chmod 755 "$bin_dir/tsu"
    touch "$MODPATH/skip_mount"
fi
set_perm_recursive "$MODPATH/system" 0 0 0755 0755