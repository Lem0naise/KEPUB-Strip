#!/bin/bash
set -euo pipefail

KEPUBIFY_VERSION="v4.0.4"
KEPUBIFY_URL="https://github.com/pgaskin/kepubify/releases/download/$KEPUBIFY_VERSION"

detect_platform() {
    local os arch

    case "$(uname -s)" in
        Linux)  os="linux" ;;
        Darwin) os="darwin" ;;
        MINGW*|MSYS*|CYGWIN*) os="windows" ;;
        *) echo "Unsupported OS: $(uname -s)"; exit 1 ;;
    esac

    case "$(uname -m)" in
        x86_64|amd64)  arch="64bit" ;;
        i686|i386)     arch="32bit" ;;
        aarch64|arm64) arch="arm64" ;;
        armv7*|armv6*|arm) arch="arm" ;;
        *) echo "Unsupported architecture: $(uname -m)"; exit 1 ;;
    esac

    echo "$os-$arch"
}

platform=$(detect_platform)
binary="kepubify-$platform"
download_url="$KEPUBIFY_URL/$binary"

if [[ "$platform" == windows-* ]]; then
    binary="$binary.exe"
    download_url="$download_url.exe"
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
dest="$SCRIPT_DIR/$binary"

echo "Downloading kepubify $KEPUBIFY_VERSION ($platform)..."
if command -v curl &>/dev/null; then
    curl -fsSL "$download_url" -o "$dest"
elif command -v wget &>/dev/null; then
    wget -q "$download_url" -O "$dest"
else
    echo "Error: neither curl nor wget found" >&2
    exit 1
fi

chmod +x "$dest"
echo "Installed: $dest"

if [[ "$binary" != "kepubify" ]]; then
    ln -sf "$binary" "$SCRIPT_DIR/kepubify"
    echo "Symlinked: $SCRIPT_DIR/kepubify -> $binary"
fi

echo ""
echo "Done. You can now run ./epubconv"
