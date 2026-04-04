class McpForge < Formula
  desc "Local proxy and governance tool for MCP servers"
  homepage "https://github.com/devesrawat/MCPForge"
  url "https://github.com/devesrawat/MCPForge/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "36c9bd6d2f1ef2d0b6b34088389cd6e127ce7d5700371a8fb837c426771997ad"
  version "0.1.1"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/forge-cli")
  end

  test do
    system "#{bin}/forge", "--version"
  end
end
