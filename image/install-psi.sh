#!/bin/sh
# Stage the pinned Cosmopolitan psi executable in an unkernel Alpine rootfs.
set -eu

if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then
    echo "Usage: sh image/install-psi.sh <psi staging directory>" >&2
    exit 2
fi

# psi v0.4.0 is source-only. Its fat Cosmopolitan build includes arm64.
source=github:siraben/psi/1b57de8821f747238ea1c2962208004fa5be141f
psi=$(nix build --no-link --print-out-paths "$source#psi-cosmocc-fat")
source_dir=$(nix flake metadata --json "$source" | node -p 'JSON.parse(require("node:fs").readFileSync(0, "utf8")).path')
install -D -m 0755 "$psi/bin/psi" "$1/usr/bin/psi"
install -D -m 0644 "$source_dir/LICENSE" "$1/usr/share/licenses/psi/LICENSE"
