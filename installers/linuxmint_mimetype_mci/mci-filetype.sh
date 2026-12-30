#!/usr/bin/env bash
# Registers *.mci files on Linux Mint (current user only).
#
#   ./mci-filetype.sh                  uses the PNG next to the script or downloads it
#   ./mci-filetype.sh my-icon.png      uses your icon (256x256 PNG)
#   ./mci-filetype.sh --uninstall      removes everything
set -euo pipefail

DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
XML="$DATA/mime/packages/mci-installer.xml"
ICON_DIR="$DATA/icons/hicolor/256x256/mimetypes"
ICON="$ICON_DIR/application-x-mci-installer.png"

ICON_FILE="linuxmint.mci.mimetype.png"
ICON_URL="https://raw.githubusercontent.com/codebabel-appbag/Lazarus/main/installers/assets/$ICON_FILE"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

die() { echo "Error: $*" >&2; exit 1; }

refresh() {
    update-mime-database "$DATA/mime"
    nemo -q >/dev/null 2>&1 || true
}

[ "$(id -u)" -ne 0 ] || die "run without sudo."
command -v update-mime-database >/dev/null || die "install the shared-mime-info package."

if [ "${1:-}" = "--uninstall" ]; then
    rm -f "$XML" "$ICON"
    mkdir -p "$DATA/mime/packages"
    refresh
    echo ".mci file type removed."
    exit 0
fi

SRC="${1:-}"
if [ -n "$SRC" ]; then
    [ -f "$SRC" ] || die "icon not found: $SRC"
    [[ "${SRC,,}" == *.png ]] || die "the icon must be a PNG."
elif [ -f "$SCRIPT_DIR/$ICON_FILE" ]; then
    SRC="$SCRIPT_DIR/$ICON_FILE"
else
    echo "Icon not found next to the script. Downloading..."
    TMP="$(mktemp)"
    trap 'rm -f "$TMP"' EXIT
    if wget -q -O "$TMP" "$ICON_URL" && [ "$(head -c 4 "$TMP" | tail -c 3)" = "PNG" ]; then
        SRC="$TMP"
    else
        echo "Warning: download failed. Using the executable icon." >&2
    fi
fi

if [ -n "$SRC" ]; then
    mkdir -p "$ICON_DIR"
    install -m 644 "$SRC" "$ICON"
    ICON_NAME="application-x-mci-installer"
else
    rm -f "$ICON"
    ICON_NAME="application-x-executable"
fi

mkdir -p "$DATA/mime/packages"
cat > "$XML" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
  <mime-type type="application/x-mci-installer">
    <comment>Mint App Installer</comment>
    <sub-class-of type="application/x-shellscript"/>
    <icon name="$ICON_NAME"/>
    <glob pattern="*.mci" weight="80"/>
  </mime-type>
</mime-info>
EOF

refresh
echo "Done: .mci files registered with icon '$ICON_NAME'."
