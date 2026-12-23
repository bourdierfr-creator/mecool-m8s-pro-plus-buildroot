#!/bin/sh
# Rassemble dans images/sd/ tout ce qu'il faut copier a la racine de la carte SD (FAT32)
set -e
BOARD_DIR="$(dirname "$0")"
SD="${BINARIES_DIR}/sd"
rm -rf "${SD}"; mkdir -p "${SD}/extlinux"
cp "${BINARIES_DIR}/Image" "${BINARIES_DIR}/meson-gxl-s905x-p212.dtb" "${BINARIES_DIR}/rootfs.cpio.gz" "${SD}/"
cp "${BINARIES_DIR}/u-boot.bin" "${SD}/u-boot.ext"
cp "${BOARD_DIR}/extlinux.conf" "${SD}/extlinux/"
"${HOST_DIR}/bin/mkimage" -A arm -O linux -T script -C none -d "${BOARD_DIR}/aml_autoscript.cmd" "${SD}/aml_autoscript"
echo ">>> Fichiers SD prets dans ${SD}"
