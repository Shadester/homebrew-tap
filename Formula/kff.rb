class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "ae3cd5ac11d1e2f24918b5f03b3cf56672c610cc7237f5ab18b61d605e7bfaff"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "37f249b7bfc09a279e51d7699b6dfc695e17980df40de8e3db0fd7e97295f736"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f5dab19db16a2cf7b6039e8603ddd6d7609e780fb48eb089a83edaf68fd6ba6"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.7.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ab41e6ca783002f541cfe1be137791021d85a1041dc3edb8a3f2ed2b7b933c4"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
