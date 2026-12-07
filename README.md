# PIF Spoof Advan X1 (Zygisk)

Modul Zygisk mandiri (tanpa modul PIF lain). Mengganti field `android.os.Build`
dan `Build.VERSION` di proses `com.google.android.gms.unstable` memakai
`module/pif.json`.

## Build
- GitHub: push folder ini ke repo, jalankan workflow `build`, ambil artifact.
- Lokal: `export ANDROID_NDK_HOME=/path/ndk && ./build.sh`
Hasil: `pif_advanx1_zygisk.zip` (flash lewat Magisk/KernelSU manager).

## Ganti fingerprint
Edit `pif.json` di `/data/adb/modules/pif_advanx1/`, lalu reboot (atau
`killall com.google.android.gms.unstable`).

## Debug
`logcat -s PIFAdv`
