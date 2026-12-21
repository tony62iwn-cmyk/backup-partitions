@echo off
title Backup Partitions - by Tony (Sahil)
echo Backup boot / vbmeta / dtbo before flashing anything.
echo Root needed. USB debugging ON. Copy Platform-Tools here.
pause
adb devices | findstr /C:"device" >nul || goto :err
for /f %%s in ('adb shell getprop ro.boot.slot_suffix') do set SLOT=%%s
echo Slot suffix: %SLOT%
adb shell su -c "mkdir -p /sdcard/partition-backup" || goto :err
set FAIL=0
for %%p in (boot vendor_boot dtbo vbmeta vbmeta_system vbmeta_vendor) do (
echo %%p%SLOT%
adb shell su -c "dd if=/dev/block/by-name/%%p%SLOT% of=/sdcard/partition-backup/%%p%SLOT%.img" || set FAIL=1
adb shell su -c "test -s /sdcard/partition-backup/%%p%SLOT%.img" || set FAIL=1
)
if "%FAIL%"=="1" goto :err
adb pull /sdcard/partition-backup . || goto :err
echo.
echo Backup files and sizes:
dir partition-backup
echo Done. Keep this folder safe. Do not share IMEI/NVRAM backups online.
pause
exit /b 0
:err
echo.
echo ERROR. Backup NOT complete. Do not flash relying on this backup.
pause
exit /b 1
