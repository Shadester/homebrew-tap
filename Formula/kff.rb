class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.1/kff-aarch64-apple-darwin.tar.gz"
      sha256 "6a24f19ff082c7c03885f486e69f31ee513994b741e21a24f2a8212d91cc55e5"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.1/kff-x86_64-apple-darwin.tar.gz"
      sha256 "cb11c1ecd368f88a74f846670958d20967c30409ebbe31a4408eb162e899a272"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.1/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93e6adcde95e3730f552c362f6b2af9f09f956054497c0b798261107cc5af5d5"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.1/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "543c45c0fb16f2db0c2071b705306d47ca223f6998d6fc167af9b5351f9868b8"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
