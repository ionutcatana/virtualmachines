#!/bin/sh
set -e
cd "$(dirname "$0")"

OVMF_CODE=/usr/share/OVMF/OVMF_CODE_4M.fd
OVMF_VARS=/usr/share/OVMF/OVMF_VARS_4M.fd
[ -f OVMF_VARS.fd ] || cp "$OVMF_VARS" OVMF_VARS.fd

exec										\
qemu-system-x86_64								\
	-M q35,accel=kvm							\
	-cpu IvyBridge,vendor=GenuineIntel					\
	-smp 4,sockets=1,cores=4,threads=1					\
	-m 4G									\
	-vga std								\
	-fw_cfg name=opt/ovmf/X-PciMmio64Mb,string=2048				\
	-drive if=pflash,format=raw,unit=0,readonly=on,file="$OVMF_CODE"	\
	-drive if=pflash,format=raw,unit=1,file=OVMF_VARS.fd			\
	-drive id=root,if=none,format=raw,file=puredarwin-wayland-x86_64.img	\
	-device ide-hd,drive=root						\
	-device qemu-xhci							\
	-device usb-kbd								\
	-device usb-mouse							\
	-audiodev pa,id=snd0							\
	-device intel-hda							\
	-device hda-duplex,audiodev=snd0					\
	-device virtio-net-pci,netdev=net					\
	-netdev user,id=net,hostfwd=tcp::10222-:22				\
	-serial mon:stdio							\
	-no-reboot								\
	-no-shutdown
