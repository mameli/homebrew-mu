class Mu < Formula
  desc "Fast, hermetic LLM runner and micro-agent in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.6/mu-aarch64-apple-darwin.tar.gz"
      sha256 "f4d1cc4b74a9676696bc47f5a97a3d3041a93681abf0b02d27f320480769e2dc"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.6/mu-x86_64-apple-darwin.tar.gz"
      sha256 "a51de08f6250f86f1a87c04091d484aad8623127836522c4dbfe60b52912a113"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.6/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef4c79e4f606864222388490c00311d4973b70c89953bf5e7a8e8b567b36c787"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.6/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33f13e12ced441cb4d4be3bb7e9a9c5958f7c40ff874f49583646e54ccefaa77"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
