class Mu < Formula
  desc "Fast, minimal personal agent harness in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.2/mu-aarch64-apple-darwin.tar.gz"
      sha256 "c1fd76b6498558dccbd0aef6db4c2b0d053a846ac705f8b26aab44b9eda8fa19"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.2/mu-x86_64-apple-darwin.tar.gz"
      sha256 "e0e6e0426fd1bfaa08182fa2e4048a273035b141369a545a617f516ccc349f73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.2/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac8ea6d7f45a9ed52292d60e29a4696567dd3d5d78506d5a9954be0da970ca3c"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.2/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab415e44c6833524079a00e491e7c674274a35abf82264ec1171ad4d3d3af1d8"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
