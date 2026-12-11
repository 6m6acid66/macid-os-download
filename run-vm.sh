#!/bin/sh
set -eu

cd "$(dirname "$0")"
ISO="$PWD/out/macid_os-x86_64.iso"
test -f "$ISO" || { echo "Build the ISO first: ./build.sh" >&2; exit 1; }

QEMU=${QEMU:-qemu-system-x86_64}
ARGS="-m 2048 -smp 2 -enable-kvm -boot d -cdrom \"$ISO\""
if [ "${UEFI:-0}" = "1" ]; then
	ARGS="-bios /usr/share/OVMF/OVMF_CODE.fd $ARGS"
fi
if [ -n "${USB:-}" ]; then
	ARGS="$ARGS -usb -device usb-host,vendorid=${USB%%:*},productid=${USB##*:}"
fi

eval exec "$QEMU" $ARGS
