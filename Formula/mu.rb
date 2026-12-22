class Mu < Formula
  desc "Fast, hermetic LLM runner and micro-agent in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.8/mu-aarch64-apple-darwin.tar.gz"
      sha256 "5610ecedbc425c8c7d92e5ca262d73c66e4f343faa46d8e63ea80b0cbc27f503"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.8/mu-x86_64-apple-darwin.tar.gz"
      sha256 "b75ccb4a637936b163d07f13a84d51db742b1a919236e2bac201c876bda73fef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.8/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a3f4620ecc4d76b402706a90a3e6b67fe38a1834ade5dcf8c9c346a3a9969cf"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.8/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e20a9c111f7cac0a5e94dddc4c3ae98138405676e77474a2b156edb4735b6037"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
