#!/bin/sh
set -e
cd "$(dirname "$0")"

wget --content-disposition "https://hydra.lab004.dev/job/puredarwin/ci-hydra/release.arm64-virt-minimal/latest/download/1"
unzstd -f puredarwin-arm64-*.zst -o puredarwin-arm64.img
rm puredarwin-arm64-*.zst
