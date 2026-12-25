class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.6.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "d4d9d707bf2ff107d3d95d4d5942cf3566945cc69b7041c69c81d306c4310756"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.6.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "337c09fe521927e18830a1f1dde75f9ebc4b426d74ad9d37310b56d809cdbbc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.6.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8961c7f56f24107fd15c33253516aef4f36dbee61daffca132441c7a8615c5ec"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.6.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48c9e535de9d362f52fb7a95dfe788c3686734dc179312cfc0f14d1e88b025b6"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
