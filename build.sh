#!/bin/bash
# Build modul Zygisk -> pif_advanx1_zygisk.zip
# Butuh: Android NDK (set ANDROID_NDK_HOME), cmake, make, curl, zip
set -e
cd "$(dirname "$0")"
NDK=${ANDROID_NDK_HOME:-${ANDROID_NDK_LATEST_HOME:-}}
[ -z "$NDK" ] && { echo "Set ANDROID_NDK_HOME dulu"; exit 1; }

if [ ! -f src/zygisk.hpp ]; then
  curl -fL -o src/zygisk.hpp \
    https://raw.githubusercontent.com/topjohnwu/zygisk-module-sample/master/module/jni/zygisk.hpp
fi

rm -rf out pif_advanx1_zygisk.zip
for abi in arm64-v8a armeabi-v7a; do
  cmake -S . -B out/$abi -G "Unix Makefiles" \
    -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
    -DANDROID_ABI=$abi -DANDROID_PLATFORM=android-26 -DCMAKE_BUILD_TYPE=Release
  cmake --build out/$abi -j
  cp out/$abi/libpifadv.so module/zygisk/$abi.so
done
(cd module && zip -r -X ../pif_advanx1_zygisk.zip . -x 'zygisk/.keep')
echo "Selesai: pif_advanx1_zygisk.zip"
