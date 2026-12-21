class Wodu < Formula
  desc "A quiet reader for Word documents and Markdown in the terminal, with the keys of Vim and Zotero Vim Plus"
  homepage "https://github.com/yebo-liu/wodu"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.5.0/wodu-aarch64-apple-darwin.tar.xz"
      sha256 "3b5ba4ba6f7523c64b30b9a4a2c2649208341367575ef43e3741522d098cdc31"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.5.0/wodu-x86_64-apple-darwin.tar.xz"
      sha256 "66c1691a5f943def302599bc27f264abb27216d1476a48ba355259181fb557ea"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.5.0/wodu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3b5926111a3633994022b832bf14cf387f5db7ed0a7b8f92be086214580ab1f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/yebo-liu/wodu/releases/download/v0.5.0/wodu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2488c1ab9d3521cf88658ef3561528017185763cff7b56beb6d49f57d6115efa"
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
