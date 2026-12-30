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
ICON="$ICON_DIR/linuxmint.mci.mimetype.png"

ICON_FILE="linuxmint.mci.mimetype.png"
ICON_URL="https://raw.githubusercontent.com/codebabel-appbag/Lazarus/main/installers/assets/$ICON_FILE"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

die() { echo "Error: $*" >&2; exit 1; }

# Copies the icon into the mimetype folders of one theme, then of the themes it inherits.
# Color themes (Mint-Y-Aqua, Mint-Y-Sand...) have no mimetype folders of their own.
install_in_theme() {
    local theme="$1" png="$2" base index="" dir size parent
    [ -n "$theme" ] && [ "$theme" != "hicolor" ] || return 0
    case "$SEEN" in *" $theme "*) return 0 ;; esac
    SEEN="$SEEN$theme "
    for base in "$HOME/.icons" "$DATA/icons" /usr/share/icons; do
        if [ -f "$base/$theme/index.theme" ]; then index="$base/$theme/index.theme"; break; fi
    done
    [ -n "$index" ] || return 0
    while read -r dir size; do
        mkdir -p "$DATA/icons/$theme/$dir"
        python3 -c 'import sys, gi
gi.require_version("GdkPixbuf", "2.0")
from gi.repository import GdkPixbuf
n = int(sys.argv[3])
GdkPixbuf.Pixbuf.new_from_file_at_size(sys.argv[1], n, n).savev(sys.argv[2], "png", [], [])' \
            "$png" "$DATA/icons/$theme/$dir/linuxmint.mci.mimetype.png" "$size"
    done < <(awk -F= '
        /^\[/ { dir = substr($0, 2, length($0) - 2); size[dir] = 0; scale[dir] = 1 }
        $1 == "Size"  { size[dir] = $2 }
        $1 == "Scale" { scale[dir] = $2 }
        END { for (d in size) if (d ~ /mime/ && d !~ /symbolic/ && size[d] > 0) print d, size[d] * scale[d] }
    ' "$index")
    for parent in $(sed -n 's/^Inherits=//p' "$index" | tr -d '\r' | tr ',' ' '); do
        install_in_theme "$parent" "$png"
    done
}

# The desktop themes take priority over "hicolor", so the icon must go into them too.
install_icons() {
    local theme
    theme="$(gsettings get org.cinnamon.desktop.interface icon-theme 2>/dev/null | tr -d "'")" || theme=""
    mkdir -p "$ICON_DIR"
    install -m 644 "$1" "$ICON"
    SEEN=" "
    install_in_theme "$theme" "$1"
}

remove_icons() {
    [ -d "$DATA/icons" ] || return 0
    find "$DATA/icons" \( -name 'linuxmint.mci.mimetype.png' -o -name 'application-x-mci-installer.png' \) -delete
}

refresh() {
    touch "$DATA/icons/hicolor" 2>/dev/null || true
    update-mime-database "$DATA/mime"
    nemo -q >/dev/null 2>&1 || true
}

[ "$(id -u)" -ne 0 ] || die "run without sudo."
command -v update-mime-database >/dev/null || die "install the shared-mime-info package."

if [ "${1:-}" = "--uninstall" ]; then
    rm -f "$XML"
    remove_icons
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

remove_icons
if [ -n "$SRC" ]; then
    install_icons "$SRC"
    ICON_NAME="linuxmint.mci.mimetype"
else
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
