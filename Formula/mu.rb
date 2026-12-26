class Mu < Formula
  desc "Fast, hermetic LLM runner and micro-agent in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.11/mu-aarch64-apple-darwin.tar.gz"
      sha256 "44e107914251e988aafe11ee27fb172d70a0bfa9c52cd11796186e5142211911"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.11/mu-x86_64-apple-darwin.tar.gz"
      sha256 "782df3df2f3424cf6331c13f062fa6b968475dfd0147decfd0c4319519a66170"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.11/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7593d6b8ed68f6cf7217bae5b228e28bc37831ba209e698df36b1d058be61c7a"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.11/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b35996aed42c53259fb412364c9ec3ee41192fa1d1dfcd6b31931cbe904ca83"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
