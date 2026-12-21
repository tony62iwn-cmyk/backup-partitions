# Backup Partitions

Backup boot, vbmeta and dtbo partitions before flashing. Root required.

Made by Tony (Sahil).

Before GSI, root or module, backup these partitions. If boot fails, you can flash them back.

## How to use
1. Copy Platform-Tools files in script folder.
2. USB debugging ON, root granted to shell.
3. Run `Backup-Partitions.bat`.

## Warning
Never share nvram/nvdata/IMEI backups. This script does not touch them.

## Download

Download the zip from Releases, unzip it, then follow steps above.
