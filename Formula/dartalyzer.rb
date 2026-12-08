# typed: strict
# frozen_string_literal: true

# Homebrew formula for Dartalyzer CLI & MCP server.
class Dartalyzer < Formula
  desc "Local-first, reactive code-intelligence and MCP engine for Dart and Flutter"
  homepage "https://micazi.dev"
  version "1.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/micazi/dartalyzer/releases/download/v1.1.0/dartalyzer-1.1.0-macos-arm64.tar.gz"
      sha256 "c2bae1938725fc6318f54a2855553e89a255a88a2d0269f1f3b1dd6553740149"
    end

    on_intel do
      url "https://github.com/micazi/dartalyzer/releases/download/v1.1.0/dartalyzer-1.1.0-macos-x64.tar.gz"
      sha256 "d7c500dc8b7aaf1bd20fdeda8a692079c2bfa081f996e2c54730dc117443a4d3"
    end
  end

  def install
    bundle_root = if (buildpath/"bundle").directory?
      buildpath/"bundle"
    else
      buildpath
    end
    libexec.install Dir["#{bundle_root}/*"]
    bin.install_symlink libexec/"bin/dartalyzer"
  end

  test do
    assert_match "dartalyzer", shell_output("#{bin}/dartalyzer --version")
    output = shell_output("#{bin}/dartalyzer init -p #{testpath} --json")
    assert_match '"initialized":true', output
  end
end
