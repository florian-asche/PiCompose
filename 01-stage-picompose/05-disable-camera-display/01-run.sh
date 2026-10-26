#!/bin/bash -e

# The satellite has no camera or display. Skipping the auto detection keeps the
# camera/codec kernel modules unloaded and saves memory on small boards.
CONFIG="${ROOTFS_DIR}/boot/firmware/config.txt"

sed -i \
  -e 's/^camera_auto_detect=.*/camera_auto_detect=0/' \
  -e 's/^display_auto_detect=.*/display_auto_detect=0/' \
  "${CONFIG}"

grep -q '^camera_auto_detect=0$' "${CONFIG}"
grep -q '^display_auto_detect=0$' "${CONFIG}"
