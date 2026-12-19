class Mu < Formula
  desc "Fast, minimal personal agent harness in Rust"
  homepage "https://github.com/mameli/mu-harness"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.4/mu-aarch64-apple-darwin.tar.gz"
      sha256 "13b63a6dbbf854bed8964c7d3323ce935295118a9da091f3016477b1c4f628d4"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.4/mu-x86_64-apple-darwin.tar.gz"
      sha256 "8633e1025f06a62ec9b6ccbeabd541d75c1b17d3b847b4553fe7903a3eb65cf2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.4/mu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "caee4b74a7acab5a05a2ea3520c9834f66f2637c6ea4e11dca6fe9ba861a50a2"
    else
      url "https://github.com/mameli/mu-harness/releases/download/v0.1.4/mu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9d1f1de2e956b3bed36eedabd1e80edf635ca9e50e13ed64da579acda0b7f2e"
    end
  end

  def install
    bin.install "mu"
  end

  test do
    assert_match "mu #{version}", shell_output("#{bin}/mu --version")
  end
end
