# This formula is maintained automatically by cargo-dist.
# It is updated on every tagged release of MCPForge.
# https://opensource.axo.dev/cargo-dist/

class McpForge < Formula
  desc "Local proxy and governance tool for MCP servers"
  homepage "https://github.com/devesrawat/MCPForge"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/devesrawat/MCPForge/releases/download/v0.1.0/forge-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_AARCH64_DARWIN"

      def install
        bin.install "forge"
      end
    end

    on_intel do
      url "https://github.com/devesrawat/MCPForge/releases/download/v0.1.0/forge-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_X86_64_DARWIN"

      def install
        bin.install "forge"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devesrawat/MCPForge/releases/download/v0.1.0/forge-aarch64-unknown-linux-musl.tar.gz"
      sha256 "PLACEHOLDER_AARCH64_LINUX"

      def install
        bin.install "forge"
      end
    end

    on_intel do
      url "https://github.com/devesrawat/MCPForge/releases/download/v0.1.0/forge-x86_64-unknown-linux-musl.tar.gz"
      sha256 "PLACEHOLDER_X86_64_LINUX"

      def install
        bin.install "forge"
      end
    end
  end

  test do
    system "#{bin}/forge", "--version"
  end
end
