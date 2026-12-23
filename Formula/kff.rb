class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.1.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "8aa3233e05473383dca1a696b06e8ba183f343bf3e0ce5ecdf83154fc741c43a"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.1.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "75a7f69444d9a8b1c69ddb22897c89f9ac91bf7a54e00c49b68299de21a31f8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.1.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8ae2367fb7295ae340e3c647d439b75653d85c21c0299b9c90a8ed36b47cf55"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.1.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a84bd508cdb7369491ac9015cd6440e6f5e6eb25b14c414cc65935e711d972b9"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
