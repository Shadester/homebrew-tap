class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.4.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "a14854e4192fd4e4af3b399926f538bb68a0cae48896c625a3624d55d6dc5ab1"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.4.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "2e6c7cd4441c38f817afffd4e86b7a29c49b82baf95388b1426456bd735831c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.4.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b5980b3aceb79746fcc79a1b575fe43c42700cdf9729d0e88b8e57091df2dea"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.4.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3243df5f877aafa9346fc0bec664a0c10df7959e2978f246704eec3ea71e19f9"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
