# OpenCode Configuration

Personal OpenCode configuration for cross-machine setup.

## What's Included

- `oh-my-openagent.json` — Custom agent definitions (Sisyphus, Hephaestus, Prometheus, Oracle, etc.)
- `opencode.json` — Main OpenCode config (plugins, MCPs, categories, experimental flags)
- `DESIGN.md` — Design system reference
- `opencode-design` — Design system config
- Custom skills:
  - `systematic-debugging`
  - `test-driven-development`
  - `shadcn`
  - `ui-ux-pro-max`

## What's NOT Included (Security)

- `~/.opencode/config.json` — Contains your private API key. You must create this manually on the new machine.

## Quick Install

```bash
# Clone the repo
git clone https://github.com/nicogatti/opencode-config.git
cd opencode-config

# Run the install script
./install.sh
```

The script will:
1. Back up any existing OpenCode config
2. Copy the configuration files to `~/.config/opencode/` and `~/.opencode/`
3. Prompt you for your OpenCode API key and create `~/.opencode/config.json`

## Manual Install

If you prefer to do it manually:

```bash
# Create directories
mkdir -p ~/.config/opencode/skills
mkdir -p ~/.opencode/skills

# Copy config files
cp .config/opencode/* ~/.config/opencode/
cp -R .config/opencode/skills/* ~/.config/opencode/skills/
cp -R .opencode/skills/* ~/.opencode/skills/

# Create your API key file
echo '{
  "apiKey": "YOUR_OPENCODE_API_KEY_HERE",
  "baseUrl": "https://api.opencode.ai",
  "version": "v1"
}' > ~/.opencode/config.json
```

## Post-Install Notes

### Apple Mail MCP
The `opencode.json` references an Apple Mail MCP with an absolute macOS path:
```json
"apple-mail": {
  "command": ["bash", "/Users/nicogatti/.local/share/apple-mail-mcp/plugin/start_mcp.sh", "--read-only"]
}
```
If you don't use this MCP on the new machine, either:
- Remove the `apple-mail` block from `~/.config/opencode/opencode.json`
- Or install the [apple-mail-mcp](https://github.com) and update the path

### Getting Your API Key
If you don't have your API key, retrieve it from your OpenCode account dashboard at https://opencode.ai

## Updating This Repo

After making changes to your local OpenCode config, update this repo:

```bash
git add .
git commit -m "Update OpenCode config"
git push
```
