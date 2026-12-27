#!/usr/bin/env bash
# Flash the hello-image to an SD card.
# Usage: ./flash.sh /dev/sdX [image.wic.xz]
set -euo pipefail

DEV="${1:-}"
IMG="${2:-$(dirname "$(readlink -f "$0")")/build/deploy-ti/images/pocketbeagle2/hello-image-pocketbeagle2.rootfs.wic.xz}"

if [[ -z "$DEV" ]]; then
    echo "Usage: $0 /dev/sdX [image.wic.xz]" >&2
    lsblk -o NAME,SIZE,RM,TRAN,MODEL,LABEL,MOUNTPOINTS >&2
    exit 1
fi
[[ -b "$DEV" ]] || { echo "Not a block device: $DEV" >&2; exit 1; }
[[ -f "$IMG" ]] || { echo "Image not found: $IMG (run kas build kas/pocketbeagle2.yml first)" >&2; exit 1; }

# Must be a whole disk, not a partition.
[[ "$(lsblk -ndo TYPE "$DEV")" == "disk" ]] || { echo "$DEV is not a whole disk (use /dev/sdX, not /dev/sdX1)" >&2; exit 1; }

# Refuse anything that is not removable/USB/SD, or that holds / or /boot.
RM="$(lsblk -ndo RM "$DEV")"
TRAN="$(lsblk -ndo TRAN "$DEV")"
if [[ "$RM" != "1" && "$TRAN" != "usb" ]] && [[ "$DEV" != /dev/mmcblk* ]]; then
    echo "Refusing: $DEV is not removable (RM=$RM, TRAN=$TRAN)." >&2
    exit 1
fi
if lsblk -nro MOUNTPOINTS "$DEV" | grep -qxE '/|/boot|/boot/efi|/home'; then
    echo "Refusing: $DEV holds a system mount." >&2
    exit 1
fi

echo "About to ERASE and flash:"
lsblk -o NAME,SIZE,MODEL,LABEL,MOUNTPOINTS "$DEV"
echo "Image: $IMG"
read -r -p "Type the device name ($DEV) to confirm: " ANSWER
[[ "$ANSWER" == "$DEV" ]] || { echo "Aborted."; exit 1; }

# Unmount any mounted partitions of the device.
for p in $(lsblk -nro PATH "$DEV" | tail -n +2); do
    mountpoint -q "$(lsblk -nro MOUNTPOINT "$p" | head -1)" 2>/dev/null && sudo umount "$p" || true
done

if command -v bmaptool >/dev/null && [[ -f "${IMG%.xz}.bmap" || -f "${IMG/.wic.xz/.wic.bmap}" ]]; then
    sudo bmaptool copy --bmap "${IMG/.wic.xz/.wic.bmap}" "$IMG" "$DEV"
else
    xzcat "$IMG" | sudo dd of="$DEV" bs=4M conv=fsync status=progress
fi
sync
echo "Done. Remove the card, hold BOOT on the board, and power on."
