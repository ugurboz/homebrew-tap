class Openchef < Formula
  desc "Orchestrate AI coding agents (Claude Code, Codex, Antigravity) across your subscriptions"
  homepage "https://openchef-agent.vercel.app/"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.1/openchef-aarch64-apple-darwin.tar.xz"
      sha256 "22ebda55337630d6f3c8d8f6fec6a112c894667e111fec63ca6555830f478773"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.1/openchef-x86_64-apple-darwin.tar.xz"
      sha256 "467d99a5aeb2c1134ce9839e7d940d9e11ba0fec322765ebfe8ff509962db0a9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.1/openchef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "13b4e44736a8be403d94ebde9a9c0988699addb656720235a1d095728d546bf2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ugurboz/openchef/releases/download/v0.1.1/openchef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ea238a9aef46eb51e0cdf755d30d830514416cdbec9bccc84ffc94d077c772b7"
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
