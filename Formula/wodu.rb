class Wodu < Formula
  desc "A quiet reader for Word documents and Markdown in the terminal, with the keys of Vim and Zotero Vim Plus"
  homepage "https://github.com/yebo-liu/wodu"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.0/wodu-aarch64-apple-darwin.tar.xz"
      sha256 "d0ed419107455a29864c36e5ae8d7227296d0ca46b9b7d437d0d842d1e90061f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.0/wodu-x86_64-apple-darwin.tar.xz"
      sha256 "c54431c545b2724bb0b50aa7dfe3cb5699c8b3c770241526ae9ad32a8026890e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.0/wodu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8254db8d59b9b25427746019917a74c3d0a49b7ef42b704c9cd4b97a14a341cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.0/wodu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "54134ef9889e20de1bd16e5b7ae85dc428af36a0761bc1a4d18888a72ec648a7"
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
      bin.install "wodu"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "wodu"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "wodu"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "wodu"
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
