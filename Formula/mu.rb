class Mu < Formula
  desc "Fast, hermetic LLM runner and micro-agent in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.9/mu-aarch64-apple-darwin.tar.gz"
      sha256 "13fa45aa664d52777031a69723f6896d287d8588869813b8abb40955d53b7761"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.9/mu-x86_64-apple-darwin.tar.gz"
      sha256 "d686b7ff3bad1cbd6b7025343e25892fd6ceb8cb4089e11cde790484ea6edb1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.9/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1608f45fc9db4c5a555d0c3c9384c54bd1936bd5887c608ff8949e52ea0fc30c"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.9/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a82b8434e32ea1b798d0a122d3eb85e80e11a91660212fef6ff691c38825197"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
