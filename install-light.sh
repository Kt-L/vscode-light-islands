#!/bin/bash
# Islands Light — install script (macOS / Linux)
# Installs only the Light theme extension. Custom UI Style, fonts,
# and settings.json are left to the user (see settings-light.json).

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo "🏝️  Islands Light Theme Installer"
echo "================================="
echo ""

if ! command -v code &> /dev/null && ! command -v cursor &> /dev/null; then
    echo -e "${RED}❌ Neither 'code' nor 'cursor' CLI was found in PATH.${NC}"
    echo "   Install VS Code or Cursor and add the shell command to PATH."
    exit 1
fi

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

install_to() {
    local target_dir="$1"
    local label="$2"
    [ -d "$target_dir" ] || return 0

    local ext_dir="$target_dir/local.islands-light-0.0.1"
    rm -rf "$ext_dir"
    mkdir -p "$ext_dir/themes"
    cp "$SCRIPT_DIR/package.json" "$ext_dir/package.json"
    cp "$SCRIPT_DIR/themes/islands-light.json" "$ext_dir/themes/islands-light.json"
    # Keep the dark theme file too because package.json registers both labels.
    cp "$SCRIPT_DIR/themes/islands-dark.json" "$ext_dir/themes/islands-dark.json"
    if [ -f "$SCRIPT_DIR/icon.png" ]; then
        cp "$SCRIPT_DIR/icon.png" "$ext_dir/icon.png"
    fi

    # Force the host to rebuild its extensions index on next launch
    rm -f "$target_dir/extensions.json"

    echo -e "${GREEN}✓ Installed to $label:${NC} $ext_dir"
}

install_to "$HOME/.vscode/extensions" "VS Code"
install_to "$HOME/.cursor/extensions"  "Cursor"
install_to "$HOME/.vscode-insiders/extensions" "VS Code Insiders"

echo ""
echo -e "${GREEN}Done.${NC}"
echo ""
echo "Next steps:"
echo "  1. Restart VS Code / Cursor."
echo "  2. Cmd+Shift+P → 'Color Theme' → pick 'Islands Light'."
echo "  3. (Optional) Install 'Custom UI Style' extension and merge"
echo "     settings-light.json into your User settings to get the"
echo "     full glass / island look."
echo ""
