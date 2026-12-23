class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.2.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "e57622bf142f9cb9e4ab0e9c1e572df73891778bc5101774940c36343ef42509"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.2.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "90a652cca2bae535a530da71d4193ca866fe98c90edb16bc7ae1c22bec4b9a88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.2.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c800d223074550313d8c8144b6176b52045bf53e9a2740dd879c0d081a7c64ef"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.2.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3213db0170887d7d9fba79a42a1ef53758f89eba006de52054880c5ee5499a7a"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
