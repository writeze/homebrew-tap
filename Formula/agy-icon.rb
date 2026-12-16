class AgyIcon < Formula
  desc "One Antigravity, multiple accounts, distinct macOS Dock icons + account-aware Finder tools"
  homepage "https://github.com/writeze/antigravity-icon-kit"
  url "https://github.com/writeze/antigravity-icon-kit/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "a23e2bfe1135d6b474b540abc5506c8aa9761bc59bf7738e12ef3935512a0c60"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "bin", "src", "mcp", "skills", "rules", "assets",
                    "plugin.json", "mcp_config.json", "README.md", "README.zh-CN.md", "LICENSE"
    chmod 0755, libexec/"bin/agy-icon"
    chmod 0755, libexec/"bin/agy-path-index"
    chmod 0755, libexec/"mcp/finder-reveal-server.py"
    chmod 0755, libexec/"mcp/quick-look-hud.js"
    bin.install_symlink libexec/"bin/agy-icon"
  end

  def caveats
    <<~EOS
      To install the Antigravity plugin (including the zero-dependency Finder Reveal MCP App)
      for your main account and all ParaGravity profiles:
        agy-icon install-plugin

      To install the zero-upload macOS Finder Quick Action (for 20MB+ files/folders):
        agy-icon install-quick-action

      Run `agy-icon doctor` to verify your macOS environment.
    EOS
  end

  test do
    assert_match "#1D3557", shell_output("#{bin}/agy-icon presets")
    assert_match "macOS:", shell_output("#{bin}/agy-icon doctor")
  end
end
