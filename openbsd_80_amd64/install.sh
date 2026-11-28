#!/bin/sh
set -e
cd "$(dirname "$0")"

MIRROR="https://cdn.openbsd.org/pub/OpenBSD/8.0/amd64"
IMG="install80.img"
DISK="openbsd_80_amd64.qcow2"
DISK_SIZE="48G"
[ -f "$IMG"  ] || wget -q -O "$IMG" "$MIRROR/$IMG"
[ -f "$DISK" ] || qemu-img create -f qcow2 "$DISK" "$DISK_SIZE"

exec			\
qemu-system-x86_64	\
	-M q35		\
	-accel kvm	\
	-cpu host	\
	-smp 4,sockets=1,cores=4,threads=1	\
	-m 8G					\
	-device virtio-rng-pci,rng=rng0			-object rng-random,id=rng0			\
	-device virtio-net-pci,netdev=net		-netdev user,id=net,hostfwd=tcp::10122-:22	\
	-device virtio-blk-pci,drive=id,bootindex=0	-drive file="$IMG",if=none,id=id,format=raw	\
	-device virtio-blk-pci,drive=hd,bootindex=1	-drive file="$DISK",if=none,id=hd,format=qcow2	\
	-nographic
