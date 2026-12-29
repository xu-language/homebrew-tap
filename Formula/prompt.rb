# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xu-language/prompt/releases/download/v0.1.1/prompt-0.1.1-macos-arm64.tar.gz"
      sha256 "2766139d3cc625c977f17e60e9a0c4b870216e60b6207447d3bd4fc2bcd64fbf"
    end

    on_intel do
      url "https://github.com/xu-language/prompt/releases/download/v0.1.1/prompt-0.1.1-macos-x64.tar.gz"
      sha256 "c090d0e94a65506858eacda8b4db2ec55f05de2477cc060630ef921954c77229"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xu-language/prompt/releases/download/v0.1.1/prompt-0.1.1-linux-arm64.tar.gz"
      sha256 "eefa2ca70e394ce11eb0f270ff4c58bda1266e247d6e662f43d8d88ad0e56b24"
    end

    on_intel do
      url "https://github.com/xu-language/prompt/releases/download/v0.1.1/prompt-0.1.1-linux-x64.tar.gz"
      sha256 "011bed59c96f0ce8c67e526011cc98aabca544246dba8f210f554b23f209d20b"
    end
  end

  def install
    libexec.install "prompt", "xush", "assets", "config.xun"
    doc.install "README.md", "README.zh-CN.md", "REFERENCES.md", "LICENSE"
    bin.write_exec_script libexec/"prompt"
    bin.write_exec_script libexec/"xush"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prompt --version")
    assert_match "SMOKE PASS", shell_output("#{bin}/prompt --smoke")
    assert_match version.to_s, shell_output("#{bin}/xush --version")
    assert_equal "tap_ok\n", shell_output("#{bin}/xush -c 'echo tap_ok'")
  end
end
