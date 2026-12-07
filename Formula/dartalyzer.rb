# typed: strict
# frozen_string_literal: true

# Homebrew formula for Dartalyzer CLI & MCP server.
class Dartalyzer < Formula
  desc "Local-first, reactive code-intelligence and MCP engine for Dart and Flutter"
  homepage "https://micazi.dev"
  version "1.0.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/micazi/dartalyzer/releases/download/v1.0.0/dartalyzer-1.0.0-macos-arm64.tar.gz"
      sha256 "7177cf1d0dad1ff0778df665df3fea7eb8e4576fc41da12bd8fde31774fb5377"
    end

    on_intel do
      url "https://github.com/micazi/dartalyzer/releases/download/v1.0.0/dartalyzer-1.0.0-macos-x64.tar.gz"
      sha256 "a6a02e06bfefde385b3cd345b0539d6522a3e80ecb95e36fcdcae0762c8da801"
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
