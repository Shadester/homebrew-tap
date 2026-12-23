class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.3.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "bdbcadc28101100eeea0298638c54decfb31949118720bca0a49643400227461"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.3.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "c2ca337aca091baf95f9650146618dd3ca09dbd7f400e08abe72f54c4f1575ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.3.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0664c18483910d9b3015c7e78cdc2c3727eb0aa41846b9deb48582c919d9169c"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.3.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cddb8946c409574ce52ca3d970f06b746b57a40b10cd1628572cca2da2ac04cd"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
