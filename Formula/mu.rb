class Mu < Formula
  desc "Fast, minimal personal agent harness in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.0/mu-aarch64-apple-darwin.tar.gz"
      sha256 "4c0be38e00e724675949d35ffc7c752c71de86ce5c7895f2cb453cfbbceae8fd"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.0/mu-x86_64-apple-darwin.tar.gz"
      sha256 "7cfc9bfe3bb2dfa014389546eb2841e18a2dba13d8081c0a565dde08db6677b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.0/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb058175433c7e93691cc63932009ab83c16bb7d5fc4670104fd0f47f4bda48d"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.0/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "681111ebbb3c15d752f46c086d1ce9c8f5abb515ee908cff853be673e0fdf332"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
