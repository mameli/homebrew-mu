class Mu < Formula
  desc "Fast, hermetic LLM runner and micro-agent in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.10/mu-aarch64-apple-darwin.tar.gz"
      sha256 "022e97cca9456676e0cd068533f9ce148441be20215462d21ada2ae4b813e23b"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.10/mu-x86_64-apple-darwin.tar.gz"
      sha256 "b569d3e66b13b3c1d1a667de531a67f6c0c2672a21c25c8d50fd59c8181d8d9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.10/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3efd773a827755fea763ee12acc33d5bae4ed725ba538cd515114151d2741be"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.10/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "003566f9c93be6283407d603664aa6a2274900a82ce9913fd609cc29ad1bcbe7"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
