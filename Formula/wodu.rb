class Wodu < Formula
  desc "A quiet reader for Word documents and Markdown in the terminal, with the keys of Vim and Zotero Vim Plus"
  homepage "https://github.com/yebo-liu/wodu"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.4.0/wodu-aarch64-apple-darwin.tar.xz"
      sha256 "ec25bdb95291730f230f2c3f9447c118be4dd62bbf4497911db888e9cb4397cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.4.0/wodu-x86_64-apple-darwin.tar.xz"
      sha256 "2a354f7288736d6e55a7973b5d36e110e40124976c152d288a7f6edfe98398d2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.4.0/wodu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "54fb416ff40bc97a4e3e7987e9d03550a60297616f7324a901cf7f1913c4a6a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.4.0/wodu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a5373159d79b9a01517b9dfe073cdce46151c987dca5b2dfd96e0d8bdee8bdb7"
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
