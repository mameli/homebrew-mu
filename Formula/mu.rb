class Mu < Formula
  desc "Fast, minimal personal agent harness in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.1/mu-aarch64-apple-darwin.tar.gz"
      sha256 "7e9bef58de1b179ed4053a57f9bbc020df4950d620b454a9b3a37ecfa3117a36"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.1/mu-x86_64-apple-darwin.tar.gz"
      sha256 "30013edfd5d57826125efbf0f542f8d79e4cec60d25e25a84a5e9aa233e255c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.1/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "368c2f380c54a549d54be614bd82f4d40aa8be06cb8a28783ee053f78630ff48"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.1/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb99db346724e426161cda35e44cb8cdfd74b19498784d7e58d76afb973bd59c"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
