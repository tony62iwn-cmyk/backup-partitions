@echo off
title Backup Partitions - by Tony (Sahil)
echo Backup boot / vbmeta / dtbo before flashing anything.
echo Root needed. USB debugging ON. Copy Platform-Tools here.
pause
adb shell su -c "mkdir -p /sdcard/partition-backup"
for %%p in (boot vendor_boot dtbo vbmeta vbmeta_system vbmeta_vendor) do (
echo %%p
adb shell su -c "dd if=/dev/block/by-name/%%p of=/sdcard/partition-backup/%%p.img"
)
adb pull /sdcard/partition-backup .
echo Done. Keep this folder safe. Do not share IMEI/NVRAM backups online.
pause
