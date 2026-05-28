#!/usr/bin/env bash
set -u

SERVER="192.168.31.100"
EXPORT="/volume2/02_HDD_unTar"
MOUNT_POINT="/Volumes/02_HDD_unTar_NFS"
OPTIONS="vers=3,tcp,resvport,rsize=1048576,wsize=1048576,rw"

echo "NAS NFS mount"
echo "Source: ${SERVER}:${EXPORT}"
echo "Target: ${MOUNT_POINT}"
echo

if mount | grep -Fq " on ${MOUNT_POINT} "; then
  echo "Already mounted: ${MOUNT_POINT}"
else
  echo "Creating mount point..."
  sudo /bin/mkdir -p "${MOUNT_POINT}" || {
    echo "ERROR: failed to create mount point."
    read -r -p "Press Enter to close..."
    exit 1
  }

  echo "Mounting..."
  sudo /sbin/mount -t nfs -o "${OPTIONS}" "${SERVER}:${EXPORT}" "${MOUNT_POINT}" || {
    echo "ERROR: mount failed."
    read -r -p "Press Enter to close..."
    exit 1
  }
fi

echo
echo "Mount entry:"
if ! mount -t nfs | grep -F "${MOUNT_POINT}"; then
  echo "ERROR: NFS mount entry not found."
  read -r -p "Press Enter to close..."
  exit 1
fi

echo
echo "Capacity:"
df -h "${MOUNT_POINT}"

echo
echo "Directory check:"
ls -la "${MOUNT_POINT}" | head

echo
echo "NFS parameters:"
nfsstat -m | sed -n "/${MOUNT_POINT//\//\\/}/,/Status flags/p"

echo
echo "OK: NAS NFS is mounted and readable."
read -r -p "Press Enter to close..."
