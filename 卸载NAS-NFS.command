#!/usr/bin/env bash
set -u

MOUNT_POINT="/Volumes/02_HDD_unTar_NFS"

echo "NAS NFS unmount"
echo "Target: ${MOUNT_POINT}"
echo

if ! mount | grep -Fq " on ${MOUNT_POINT} "; then
  echo "Not mounted: ${MOUNT_POINT}"
  read -r -p "Press Enter to close..."
  exit 0
fi

echo "Unmounting..."
if ! sudo /sbin/umount "${MOUNT_POINT}"; then
  echo
  echo "Normal unmount failed. Processes using this mount:"
  lsof +f -- "${MOUNT_POINT}" || true
  echo
  echo "Close those apps/Terminal tabs or cd out of the mount, then run this again."
  echo "If you must force unmount, run this manually:"
  echo "  sudo /sbin/umount -f ${MOUNT_POINT}"
  read -r -p "Press Enter to close..."
  exit 1
fi

if mount | grep -Fq " on ${MOUNT_POINT} "; then
  echo "ERROR: still mounted: ${MOUNT_POINT}"
  read -r -p "Press Enter to close..."
  exit 1
fi

echo "OK: unmounted ${MOUNT_POINT}"
read -r -p "Press Enter to close..."
