class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.2/kff-aarch64-apple-darwin.tar.gz"
      sha256 "e513fa0835b2f8827750c7a3de8e722fa26fc61340f6ea325f214ab2b6e249c7"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.2/kff-x86_64-apple-darwin.tar.gz"
      sha256 "505bd4aacc44896b52e6b5a626989cb3e81ef590cf8764ce978494659b1618af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.2/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aefc210d7480a8e42684927106abad29c5381e2816d34125b6fe86a8e8ab93b4"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.2/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4fc0297802c5edeb0a2f9d0a02def71cdbd4c523320eb99ddc1d4532d3cb7787"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
