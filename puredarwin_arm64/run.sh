#!/bin/sh
set -e
cd "$(dirname "$0")"

AAVMF_CODE=/usr/share/AAVMF/AAVMF_CODE.no-secboot.fd
AAVMF_VARS=/usr/share/AAVMF/AAVMF_VARS.fd
[ -f AAVMF_VARS.fd ] || cp "$AAVMF_VARS" AAVMF_VARS.fd

exec										\
qemu-system-aarch64								\
	-machine virt,gic-version=3						\
	-accel tcg								\
	-cpu neoverse-n2							\
	-smp 4									\
	-m 4G									\
	-nographic								\
	-boot order=c,strict=on							\
	-drive if=pflash,format=raw,unit=0,readonly=on,file="$AAVMF_CODE"	\
	-drive if=pflash,format=raw,unit=1,file=AAVMF_VARS.fd			\
	-drive id=root,if=none,format=raw,file=puredarwin-arm64.img		\
	-device virtio-blk-pci,drive=root,bootindex=1				\
	-device virtio-net-pci,netdev=net					\
	-netdev user,id=net,hostfwd=tcp::10322-:22
