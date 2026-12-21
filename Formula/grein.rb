class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.20.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.4/grein-v0.20.4-aarch64-apple-darwin.tar.gz"
      sha256 "2cf28437051300fb16cf187f9ee0a04107cd9746aaea42d2969f978bd5132618"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.4/grein-v0.20.4-x86_64-apple-darwin.tar.gz"
      sha256 "4421b46536417de13bb255be136f1ff629300cfb720900bd76a0eed2c22ac3f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.4/grein-v0.20.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "490e72c95df3a5715abccaa21855c8d4d51bcaafbcc8620f6cd40ebfc8bbf8ff"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.4/grein-v0.20.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c636615d8855d5babe21b0912cd5ef6b6d3e00cc19eeaaca28d32556b298984"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
