#!/bin/sh
set -e
cd "$(dirname "$0")"

wget --content-disposition "https://hydra.lab004.dev/job/puredarwin/ci-hydra/release.minimal/latest/download/1"
unzstd -f puredarwin-minimal-*.zst -o puredarwin-minimal-x86_64.img
rm puredarwin-minimal-*.zst
