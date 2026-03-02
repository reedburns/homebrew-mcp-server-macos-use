# homebrew-mcp-server-macos-use

Homebrew tap for [mcp-server-macos-use](https://github.com/mediar-ai/mcp-server-macos-use) — MCP server for controlling macOS via Accessibility API.

## Install

```bash
brew tap reedburns/mcp-server-macos-use
brew install mcp-server-macos-use
```

## Usage

After installing, grant Accessibility permissions:
**System Settings → Privacy & Security → Accessibility**

Configure your MCP client (Claude Desktop, Cursor, OpenClaw, etc.):

```json
{
  "mcpServers": {
    "macos-use": {
      "command": "mcp-server-macos-use"
    }
  }
}
```

## Update

```bash
brew upgrade mcp-server-macos-use
```
