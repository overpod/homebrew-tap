class DifyMcpServer < Formula
  desc "MCP server for Dify Console API — 52 tools for apps, workflows, KB, models, plugins"
  homepage "https://github.com/overpod/dify-mcp-server"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/overpod/dify-mcp-server/releases/download/v#{version}/dify-mcp-server-darwin-arm64"
      sha256 "8b8b2e0efb0baf7ca66a160fa412d370d573f6fac1b7f17dd31cbe581ed163cf"
    else
      url "https://github.com/overpod/dify-mcp-server/releases/download/v#{version}/dify-mcp-server-darwin-x64"
      sha256 "e0538d74aad380faf93099b7fb7da5540bc8dc1870d0b92ada0c80d4c864148f"
    end
  end

  on_linux do
    url "https://github.com/overpod/dify-mcp-server/releases/download/v#{version}/dify-mcp-server-linux-x64"
    sha256 "6fc3c18fc8aba477c20ac4f04ef10c24daa841f125e95bf3647deb438b334053"
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "dify-mcp-server-darwin-arm64" => "dify-mcp-server"
    elsif OS.mac?
      bin.install "dify-mcp-server-darwin-x64" => "dify-mcp-server"
    else
      bin.install "dify-mcp-server-linux-x64" => "dify-mcp-server"
    end
  end

  test do
    assert_match "DIFY_BASE_URL", shell_output("#{bin}/dify-mcp-server 2>&1", 1)
  end
end
