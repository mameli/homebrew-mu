class Mu < Formula
  desc "Fast, minimal personal agent harness in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.3/mu-aarch64-apple-darwin.tar.gz"
      sha256 "5ad7c48d27b75bb94ec152069239b307840bf1d9bfb67c25236d2cd73befe91d"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.3/mu-x86_64-apple-darwin.tar.gz"
      sha256 "a98ff29762c276b0a47f2ed818c38c7db58fee7f030ba79625c3c5b60130be5d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.3/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6cd2bf48b5e591648b496349b6d881148db08e90cd038c23261303f65e0ef5de"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.3/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c3de36c6a775e52db828387eff90f690686192b4243ae20772c9f77764e3b5a"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
