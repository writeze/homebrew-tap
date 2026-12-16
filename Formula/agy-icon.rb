class AgyIcon < Formula
  desc "Update-proof custom macOS icons, multi-account launchers & Finder tools for Google Antigravity"
  homepage "https://github.com/writeze/antigravity-icon-kit"
  url "https://github.com/writeze/antigravity-icon-kit/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "03653885c471ef721e7ed07478a1f580a972a7e8c47e355e9d6239be6d285fd2"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "bin", "src", "mcp", "skills", "rules", "assets",
                    "plugin.json", "mcp_config.json", "README.md", "README.zh-CN.md", "LICENSE"
    chmod 0755, libexec/"bin/agy-icon"
    chmod 0755, libexec/"bin/agy-path-index"
    chmod 0755, libexec/"mcp/finder-reveal-server.py"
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
