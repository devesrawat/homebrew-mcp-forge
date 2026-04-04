class McpForge < Formula
  desc "Local proxy and governance tool for MCP servers"
  homepage "https://github.com/devesrawat/MCPForge"
  url "https://github.com/devesrawat/MCPForge/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "7b4ac949dd47729b210e827c6c5b5bd20e8f8dc05f80d870261bcf9a7aaca3a4"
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
