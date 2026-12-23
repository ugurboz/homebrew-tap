class Openchef < Formula
  desc "Orchestrate AI coding agents (Claude Code, Codex, Antigravity) across your subscriptions"
  homepage "https://openchef-agent.vercel.app/"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.0/openchef-aarch64-apple-darwin.tar.xz"
      sha256 "35a5983137db3987c4f323ba4d36d445bbab54d77947e62a61cb9256710cdd79"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.0/openchef-x86_64-apple-darwin.tar.xz"
      sha256 "bf399336378d598e7f5e2fa653ef2b24a1772bc8a36a9e894dcc48c39ce4e092"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.0/openchef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ad79b9cc6f4d4ee5e8abdf19b9e119886f4aa847a725441cf21b27f2116832e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.0/openchef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "398245cd4003aa67fadcad3b3dbb3febfe86d88106503894f7cf8bf8ea4bbbea"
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
