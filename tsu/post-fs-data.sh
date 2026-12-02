DIR="${0%/*}"

for path in /data/adb/ksu/bin /data/adb/ap/bin; do
    if [ -d "$path" ] && [ ! -f "$path/tsu" ] && [ -f "$DIR/system/bin/tsu" ]; then
        cp "$DIR/system/bin/tsu" "$path"
        chmod +x "$path/tsu"
    fi
done
