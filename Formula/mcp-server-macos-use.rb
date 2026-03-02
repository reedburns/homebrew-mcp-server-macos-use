class McpServerMacosUse < Formula
  desc "MCP server for controlling macOS via Accessibility API"
  homepage "https://github.com/mediar-ai/mcp-server-macos-use"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reedburns/mcp-server-macos-use/releases/download/v0.1.0/mcp-server-macos-use-0.1.0-arm64.tar.gz"
      sha256 "159c843862aeffaabeb4d432428209e2ac6d6cb3f44ad8100b813b0908a1157e"
    else
      url "https://github.com/reedburns/mcp-server-macos-use/releases/download/v0.1.0/mcp-server-macos-use-0.1.0-x86_64.tar.gz"
      sha256 "3d4967f57a374ac0e1f781381c2e165f26edee5fa4a107ddaa91b68fb66a4ac5"
    end
  end

  depends_on :macos

  def install
    bin.install "mcp-server-macos-use"
  end

  def caveats
    <<~EOS
      mcp-server-macos-use requires Accessibility permissions.

      Grant access in:
        System Settings → Privacy & Security → Accessibility

      MCP config (Claude Desktop / Cursor / OpenClaw):
        {
          "mcpServers": {
            "macos-use": {
              "command": "#{bin}/mcp-server-macos-use"
            }
          }
        }
    EOS
  end

  test do
    assert_predicate bin/"mcp-server-macos-use", :executable?
  end
end
