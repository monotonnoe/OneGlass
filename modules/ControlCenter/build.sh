#!/bin/sh
# Builds ControlCenter from smali/ and base/.
# Needs: Java 17, Python 3, Android build-tools (zipalign, apksigner) in BUILD_TOOLS,
# the smali 3.0.9 jars (com.android.tools.smali:smali and its dependencies) in SMALI_JARS,
# and the signing key: KEYSTORE (PKCS12), KEY_ALIAS, KEYSTORE_PASS_FILE.
set -e
cd "$(dirname "$0")"
: "${BUILD_TOOLS:?Android build-tools folder}"
: "${SMALI_JARS:?folder with the smali jars}"
: "${KEYSTORE:?PKCS12 key store}"
: "${KEY_ALIAS:?key alias}"
: "${KEYSTORE_PASS_FILE:?file with the key store password}"
mkdir -p out
# Glass by Owegv SDK: its smali (baksmali of the SDK's classes.dex) is not in the repository;
# put it in owegv-sdk/ to build it in. Without it the activation screen reports the missing SDK.
SRC=smali
[ -d owegv-sdk ] && SRC="$SRC owegv-sdk"
# Glass by Owegv GPU SDK: smali of its classes.dex in owegv-gpu-sdk/, and in owegv-gpu/ its
# glass-gpu.bin, libowegv_gpu_glass.so and (once issued) gpu-license.json. Not in the repository.
[ -d owegv-gpu-sdk ] && SRC="$SRC owegv-gpu-sdk"
java -cp "$SMALI_JARS/*" com.android.tools.smali.smali.Main a --api 26 -o out/classes.dex $SRC
python3 pack.py base out/classes.dex out/unsigned.apk owegv-gpu
"$BUILD_TOOLS/zipalign" -f -P 16 4 out/unsigned.apk out/aligned.apk
"$BUILD_TOOLS/apksigner" sign --ks "$KEYSTORE" --ks-type PKCS12 --ks-key-alias "$KEY_ALIAS" \
    --ks-pass "file:$KEYSTORE_PASS_FILE" --out out/ControlCenter.apk out/aligned.apk
echo "out/ControlCenter.apk"
