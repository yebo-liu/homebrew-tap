class Wodu < Formula
  desc "A quiet reader for Word documents and Markdown in the terminal, with the keys of Vim and Zotero Vim Plus"
  homepage "https://github.com/yebo-liu/wodu"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.6.0/wodu-aarch64-apple-darwin.tar.xz"
      sha256 "4c118a05c73aa670af95199c742c53f770cdbf3b2ed6ac0de8e06aa054a1410f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.6.0/wodu-x86_64-apple-darwin.tar.xz"
      sha256 "b31424b49665722e7d22a3ed1fd9cc47d3f166fb5c3a5fc626edf51b501fc508"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.6.0/wodu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6e014b74612cd5328ebf9d9019aab04487ba204d7321039d7fafa040f1fd028f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.6.0/wodu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dddcf59162c5c78d6e8ab7537e5171cd2c5f16e0fe21b52917cfef78f82df100"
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
