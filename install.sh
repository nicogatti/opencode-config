#!/bin/bash
set -e

CONFIG_DIR="$HOME/.config/opencode"
OPENCODE_DIR="$HOME/.opencode"
BACKUP_DIR="$HOME/.opencode-backup-$(date +%Y%m%d-%H%M%S)"

echo "=== OpenCode Config Installer ==="
echo ""

if [ -d "$CONFIG_DIR" ] || [ -d "$OPENCODE_DIR" ]; then
    echo "Existing OpenCode configuration found."
    read -p "Create backup before overwriting? [Y/n] " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Nn]$ ]]; then
        echo "Creating backup at $BACKUP_DIR ..."
        mkdir -p "$BACKUP_DIR"
        [ -d "$CONFIG_DIR" ] && cp -R "$CONFIG_DIR" "$BACKUP_DIR/config"
        [ -d "$OPENCODE_DIR" ] && cp -R "$OPENCODE_DIR" "$BACKUP_DIR/opencode"
        echo "Backup complete."
        echo ""
    fi
fi

echo "Creating directories..."
mkdir -p "$CONFIG_DIR/skills"
mkdir -p "$OPENCODE_DIR/skills"

echo "Copying configuration files..."
cp .config/opencode/opencode.json "$CONFIG_DIR/"
cp .config/opencode/oh-my-openagent.json "$CONFIG_DIR/"
[ -f .config/opencode/DESIGN.md ] && cp .config/opencode/DESIGN.md "$CONFIG_DIR/"
[ -f .config/opencode/opencode-design ] && cp .config/opencode/opencode-design "$CONFIG_DIR/"

echo "Copying skills..."
if [ -d .config/opencode/skills ]; then
    cp -R .config/opencode/skills/* "$CONFIG_DIR/skills/" 2>/dev/null || true
fi
if [ -d .opencode/skills ]; then
    cp -R .opencode/skills/* "$OPENCODE_DIR/skills/" 2>/dev/null || true
fi

echo ""
echo "----------------------------------------"
if [ -f "$OPENCODE_DIR/config.json" ]; then
    echo "An existing API key config was found at ~/.opencode/config.json"
    read -p "Do you want to update it with a new API key? [y/N] " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Keeping existing API key config."
        echo ""
        echo "=== Installation complete! ==="
        exit 0
    fi
fi

echo "Please enter your OpenCode API key:"
read -s API_KEY
echo ""

if [ -z "$API_KEY" ]; then
    echo "WARNING: No API key provided. You must manually create ~/.opencode/config.json"
    echo "with your API key before using OpenCode."
else
    cat > "$OPENCODE_DIR/config.json" <<EOF
{
  "apiKey": "$API_KEY",
  "baseUrl": "https://api.opencode.ai",
  "version": "v1"
}
EOF
    echo "API key saved to ~/.opencode/config.json"
fi

echo ""
echo "=== Installation complete! ==="
echo ""
echo "Next steps:"
echo "1. If you use the Apple Mail MCP, update the path in ~/.config/opencode/opencode.json"
echo "2. Run 'opencode' to verify everything works"
echo ""
