class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.9.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "2dbee2908cea7540d48ba570dec65e310e626f96141cdc4cb61220f2e3fd84f5"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.9.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "1128e6a946b3bd97280968b4d69c54d32d4fcb5e5aa74a108b947e24dfa2d58c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.9.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84cb8488b4a611b43810ccd94469ab2b6455252a3591c46cefa3e327cba5d3b3"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.9.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee66137dfafb96367275ec03be0f620a35ba503edf2af82dcc28227307f88c79"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
