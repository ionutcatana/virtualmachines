#!/bin/sh
set -e
cd "$(dirname "$0")"

MIRROR="https://cdn.openbsd.org/pub/OpenBSD/8.0/riscv64"
IMG="install80.img"
DISK="openbsd_80_riscv64.qcow2"
DISK_SIZE="48G"
[ -f "$IMG"  ] || wget -q -O "$IMG" "$MIRROR/$IMG"
[ -f "$DISK" ] || qemu-img create -f qcow2 "$DISK" "$DISK_SIZE"

exec			\
qemu-system-riscv64	\
	-M virt		\
	-cpu rva23s64	\
	-smp 4,sockets=1,cores=4,threads=1	\
	-m 4G					\
	-bios /usr/lib/riscv64-linux-gnu/opensbi/generic/fw_dynamic.bin	\
	-kernel /usr/lib/u-boot/qemu-riscv64_smode/uboot.elf		\
	-device virtio-rng-device,rng=rng0	-object rng-random,id=rng0	\
	-device virtio-net-device,netdev=net	-netdev user,id=net,hostfwd=tcp::10022-:22	\
	-device virtio-blk-device,drive=id	-drive file=install80.img,if=none,id=id,format=raw		\
	-device virtio-blk-device,drive=hd	-drive file=openbsd_80_riscv64.qcow2,if=none,id=hd,format=qcow2	\
	-nographic
