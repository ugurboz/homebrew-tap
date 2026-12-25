class Openchef < Formula
  desc "Orchestrate AI coding agents (Claude Code, Codex, Antigravity) across your subscriptions"
  homepage "https://openchef-agent.vercel.app/"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.2/openchef-aarch64-apple-darwin.tar.xz"
      sha256 "48cbc59326b26bd0455b7b5293a6051b3a6b01a88cff51035860a6fded0034b8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.2/openchef-x86_64-apple-darwin.tar.xz"
      sha256 "970491a4cf99e5a626c2bea9c4708f6c605daab52d88729378af18bc06c9fb6c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.2/openchef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "085508dceec111a93eb384ea4ea1ba00c22e078a7fe0da2134f000a4ed1ef44c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.2/openchef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f7be21d134d5b982694450eb50c2a66f053d6fe13a26b45da94a33496f5cc111"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "openchef"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "openchef"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "openchef"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "openchef"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
