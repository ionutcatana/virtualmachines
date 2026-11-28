#!/bin/sh
set -e
cd "$(dirname "$0")"

exec			\
qemu-system-x86_64	\
	-M q35		\
	-accel kvm	\
	-cpu host	\
	-smp 4,sockets=1,cores=4,threads=1	\
	-m 8G					\
	-device virtio-rng-pci,rng=rng0		-object rng-random,id=rng0			\
	-device virtio-net-pci,netdev=net	-netdev user,id=net,hostfwd=tcp::10122-:22	\
	-device virtio-blk-pci,drive=hd		-drive file=openbsd_80_amd64.qcow2,if=none,id=hd,format=qcow2	\
	-nographic
