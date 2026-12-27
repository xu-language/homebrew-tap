# typed: false
# frozen_string_literal: true

class Xu < Formula
  desc "Systems language with inferred ownership, zero GC, and M:N concurrency"
  homepage "https://xulang.org"
  version "0.21.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/xulang-org/xu/releases/download/v0.21.0/xu-v0.21.0-macos-arm64.tar.gz"
      sha256 "fb5d8002c03fe1cfc147845775ac9dad7518c120880ec8ff9c7c81313bf1de09"
    end

    on_intel do
      url "https://github.com/xulang-org/xu/releases/download/v0.21.0/xu-v0.21.0-macos-x64.tar.gz"
      sha256 "4f8b135348b27f54ee30eea9d7eea72cbde50eae5fff417b601ec485b026a6c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xulang-org/xu/releases/download/v0.21.0/xu-v0.21.0-linux-arm64.tar.gz"
      sha256 "3f48bf6ee1cde0e2f667a145b905af582e8234498375f85a644e9d703413e4f1"
    end

    on_intel do
      url "https://github.com/xulang-org/xu/releases/download/v0.21.0/xu-v0.21.0-linux-x64.tar.gz"
      sha256 "58529029cc2b6819f377e5275dd98c8c5fa174e874935867843bc2234fbd2304"
    end
  end

  def install
    libexec.install "bin", "src", "packages", "include", "VERSION", "TARGET", "bundle.json"
    %w[editors examples env.sh].each do |entry|
      libexec.install entry if File.exist?(entry)
    end
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    include.install_symlink libexec/"include/xu_native.h" if (libexec/"include/xu_native.h").exist?

    # Use exec wrapper scripts instead of symlinks so argv[0] resolves to
    # #{libexec}/bin/xu and auto-discovers #{libexec}/src without XU_ROOT.
    %w[
      xu
      xu-desktop
      xu-doc
      xu-doctor
      xu-fmt
      xu-lsp
      xu-map
      xu-native
      xu-phone
      xu-setup
      xu-update
      xu-xacp
    ].each do |tool|
      tool_path = libexec/"bin"/tool
      bin.write_exec_script tool_path if tool_path.exist?
    end
  end

  def caveats
    <<~EOS
      The full Xu SDK (bin/, src/, packages/, include/, editors/, examples/) is
      installed under:
        #{opt_libexec}

      `xu` automatically detects XU_ROOT and XU_STDLIB_ROOT without extra
      environment variables.

      For Homebrew-managed installations, upgrade with:
        brew upgrade xulang-org/tap/xu
      instead of `xu update`.
    EOS
  end

  test do
    ENV.delete("XU_ROOT")
    ENV.delete("XU_STDLIB_ROOT")

    assert_match version.to_s, shell_output("#{bin}/xu --version")

    inventory = shell_output("#{bin}/xu version --all")
    assert_match version.to_s, inventory
    assert_match (libexec/"src").to_s, inventory
    %w[
      xu-fmt
      xu-doc
      xu-map
      xu-doctor
      xu-desktop
      xu-phone
      xu-native
      xu-xacp
      xu-lsp
      xu-setup
      xu-update
    ].each do |sibling|
      assert_match(/#{Regexp.escape(sibling)}\s+ok\b/, inventory)
    end

    %w[
      xu-fmt
      xu-doc
      xu-doctor
      xu-lsp
      xu-map
      xu-native
      xu-xacp
      xu-desktop
      xu-phone
    ].each do |tool|
      assert_match version.to_s, shell_output("#{bin}/#{tool} --version")
    end

    (testpath/"hello.xu").write <<~XU
      @main

      fn main() {
          println("hello from homebrew xu")
      }
    XU
    system bin/"xu", "build", "hello.xu", "-o", "hello"
    assert_equal "hello from homebrew xu\n", shell_output("./hello")
  end
end
