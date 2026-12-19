class Wodu < Formula
  desc "A quiet reader for Word documents and Markdown in the terminal, with the keys of Vim and Zotero Vim Plus"
  homepage "https://github.com/yebo-liu/wodu"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.1/wodu-aarch64-apple-darwin.tar.xz"
      sha256 "94aa5f3334262dc8584d106ece1c4edc98a15a69dbd36e488fb9d4f92f62917b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.1/wodu-x86_64-apple-darwin.tar.xz"
      sha256 "c4d14b7e125d755732e788ebd81f2e65baf2225afcd8f5bdf6676e506002947b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.1/wodu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4588e4272a77a28dd90e755ab7fef586310532f0c0283affad7d4708bd3658d6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.3.1/wodu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2cb328f7094705e10b46e95dcf58ccab75d8bb4f8a3cf75d5fc740344f092f09"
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
