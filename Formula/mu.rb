class Mu < Formula
  desc "Fast, hermetic LLM runner and micro-agent in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.7/mu-aarch64-apple-darwin.tar.gz"
      sha256 "e2e4683f0770fd44039ab584b72331e9870a18effa52fbb116bd744beb3b46a8"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.7/mu-x86_64-apple-darwin.tar.gz"
      sha256 "6a0b018faa029f300da5b6cafd4c0ff05301b0e2cc78bd2f89fe40372661d2d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.7/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45430b05bee70bcf21ef9e8cc021062638afff920d783417aae59ffe504118b4"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.7/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ede5f5b772660f8b2a5cf47504f9785e84d95fbd975f01e01afff7fb3db41b08"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
