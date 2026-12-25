class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.5.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "112f802994f73bc1cdda9256b5cdad6f721651861911640de983fc484f1761a6"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.5.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "249e870babb8a6e40a1accb9fa21c936fd94209525d55653df4ca7a427017578"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.5.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "baadad4b3c992cca81d2c1151a1e18b074946c2d67b264ec9f48b14a1c0a5556"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.5.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57fddf363a25d3f073ce6cc60481aa799e3132ab8c5ca03c6bf3affccfd0064d"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
