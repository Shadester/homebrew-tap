class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.1/kff-aarch64-apple-darwin.tar.gz"
      sha256 "9ee4c323fa538abee32c0fef2bf10c4ce711ebd7d00a1b8bc82755eaddd10717"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.1/kff-x86_64-apple-darwin.tar.gz"
      sha256 "61cfe4d10e0ec36e017e788a6c0680c1c86e5c53902b3f92fb4ece79347c4fe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.1/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "545ff4694ed7f224d5054b0a9e26266db7503b40440d52c98e043cb60a9ccf14"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.1/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b99a2213c65e3683337a2fc8f8eda03f83b8faf9af67d87bc4fa7a649e2e08bc"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
