#!/bin/sh
set -e
cd "$(dirname "$0")"

wget --content-disposition "https://hydra.lab004.dev/job/puredarwin/ci-hydra/release.wayland/latest/download/1"
unzstd -f puredarwin-wayland-*.zst -o puredarwin-wayland-x86_64.img
rm puredarwin-wayland-*.zst
