#!/usr/bin/env bash
# Installs the system packages Lazarus needs to build and debug programs.
#
#   bash capability-pack.sh           installs what is missing
#   bash capability-pack.sh --check   only lists what is missing
set -euo pipefail

PACKAGES=(binutils make gdb libgtk2.0-dev)

command -v apt-get >/dev/null || { echo "Error: this script needs apt (Debian, Ubuntu, Linux Mint)." >&2; exit 1; }

missing=()
for pkg in "${PACKAGES[@]}"; do
    if dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null | grep -q "install ok installed"; then
        echo "[ok]      $pkg"
    else
        echo "[missing] $pkg"
        missing+=("$pkg")
    fi
done

if [ "${#missing[@]}" -eq 0 ]; then
    echo "Nothing to install."
    exit 0
fi

[ "${1:-}" != "--check" ] || exit 0

SUDO=""
[ "$(id -u)" -eq 0 ] || SUDO="sudo"
$SUDO apt-get update
$SUDO apt-get install -y "${missing[@]}"
echo "Done."
