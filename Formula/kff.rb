class Kff < Formula
  desc "Kung Fu Flash USB tools and C64 terminal"
  homepage "https://github.com/Shadester/kungfuflash-rs"
  license "Zlib"

  on_macos do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.0/kff-aarch64-apple-darwin.tar.gz"
      sha256 "e879ddf8575c9f34631a0ca83dad646bca651c46c9a5ba359b6bc948969b6f25"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.0/kff-x86_64-apple-darwin.tar.gz"
      sha256 "e22b7cc4d3ffe455b0d2847942c33797eeb52ebd76e6810a1cd45920106538c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.0/kff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12ae03469ebe1c1ae30a51ca7cc90626bba7ded50c21b1371e8c854b746587dd"
    end
    on_intel do
      url "https://github.com/Shadester/kungfuflash-rs/releases/download/v0.8.0/kff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a76fdbafb0efe59bb8df742417340413d70ffb364bf0059f45a29bc75934320"
    end
  end

  def install
    bin.install "kff"
  end

  test do
    system bin/"kff", "--help"
  end
end
