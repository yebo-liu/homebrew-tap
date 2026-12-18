class Mauna < Formula
  desc "A quiet reader for Word documents in the terminal, with the keys of Vim and Zotero Vim Plus"
  homepage "https://github.com/yebo-liu/mauna"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/mauna/releases/download/v0.2.0/mauna-aarch64-apple-darwin.tar.xz"
      sha256 "2b209186cff26b15edc20a0fb729a40d35626d2497137355ce984ac623aa1d9e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/mauna/releases/download/v0.2.0/mauna-x86_64-apple-darwin.tar.xz"
      sha256 "ebee365d3bab9d128a7d1f2b193265a2cabd8f71f8e87124972843feefb00f64"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/mauna/releases/download/v0.2.0/mauna-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fb93d28a2bffd5f03eb158b098a5cb0bdc1a26a568c63e60055c1e62cb296aad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/mauna/releases/download/v0.2.0/mauna-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "edfebb7154c6842f13a1fe2179c9917f98a230896e4d4c14055b0dfab232e2de"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "mauna"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mauna"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mauna"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mauna"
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
