class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.7.0/grein-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "4e0128d53602e6c659d2eb0a297c171b07dac736ca6c1fb5789f350d3b492ae6"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.7.0/grein-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "02459c01c1485e18f09dbc2cfc7682083477d1d379da8bdd1ce191964664dd7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.7.0/grein-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "086d6432eddc0a32da88d5951cf7e107f936060b28e52b18391dee2d8bce1261"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.7.0/grein-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8cc03ba730679518ee87672f96b53f0c9801f15fd273deaf6b400079be9aa0b"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
