#!/bin/sh
# Builds the empty icon pack that StoreIcons fills on the phone:
# ../src/main/assets/pack-template.zip (unsigned; SLOTS transparent placeholder drawables).
# Needs Python 3 and Android build-tools' aapt2 plus a platform android.jar:
#   AAPT2=/path/to/build-tools/35.0.0/aapt2 ANDROID_JAR=/path/to/platforms/android-34/android.jar ./make_template.sh
set -e
cd "$(dirname "$0")"
: "${AAPT2:?aapt2}"
: "${ANDROID_JAR:?android.jar}"
SLOTS=${SLOTS:-800}
W=$(mktemp -d)
mkdir -p "$W/res/drawable-nodpi" "$W/res/xml"
python3 - "$W/res/drawable-nodpi" "$SLOTS" <<'PY'
import struct, sys, zlib
out, n = sys.argv[1], int(sys.argv[2])
def png(seed):
    # 1x1 RGBA, fully transparent; the colour differs so that no two files are the same.
    raw = b'\0' + bytes([seed & 255, (seed >> 8) & 255, 0, 0])
    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', 1, 1, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(raw)) + chunk(b'IEND', b''))
for i in range(n):
    open('%s/i%d.png' % (out, i), 'wb').write(png(i + 1))
open('%s/ic_pack.png' % out, 'wb').write(png(0))
PY
printf '<?xml version="1.0" encoding="utf-8"?>\n<resources />\n' > "$W/res/xml/appfilter.xml"
"$AAPT2" compile --no-crunch --dir "$W/res" -o "$W/res.zip"
"$AAPT2" link -o "$W/pack.apk" -I "$ANDROID_JAR" --manifest AndroidManifest.xml \
    --min-sdk-version 26 --target-sdk-version 34 --version-code 1 --version-name 1 "$W/res.zip"
cp "$W/pack.apk" ../src/main/assets/pack-template.zip
rm -rf "$W"
echo "../src/main/assets/pack-template.zip ($SLOTS slots)"
