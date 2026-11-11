class Meristem < Formula
  desc "Meristem: the installable omni-harness for agent workspaces. The binary is `lane`."
  homepage "https://github.com/SiriusBitsLLC/meristem-releases"
  version "0.1.0-beta.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SiriusBitsLLC/meristem-releases/releases/download/v0.1.0-beta.1/meristem-aarch64-apple-darwin.tar.xz"
      sha256 "20eba09428013f8a9577c3b85ef95ee87f69d4d2b78b70e19014d2866ac64a4b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SiriusBitsLLC/meristem-releases/releases/download/v0.1.0-beta.1/meristem-x86_64-apple-darwin.tar.xz"
      sha256 "279730d023d0325bd311a1b9785704c9f7fdfabfd0854c0c58e5c3c3b28e1036"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SiriusBitsLLC/meristem-releases/releases/download/v0.1.0-beta.1/meristem-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aa42b966c56424ecb404501d00f49eec114af80dbb2568f134ef367272babb10"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SiriusBitsLLC/meristem-releases/releases/download/v0.1.0-beta.1/meristem-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "da72abaee7641b1e3297b5f273a1a574e49c85a20cddd2817d73943e79c597fa"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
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
      bin.install "lane"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lane"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lane"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lane"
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
