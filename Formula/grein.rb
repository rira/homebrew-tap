class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.12.1/grein-v0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "6bbb1a6b9a2e375dafc1d7390d34d978afa382f40746f61f52d2274562a69bad"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.12.1/grein-v0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "5e6a2b314186c7dd0a2c1b94c1ecb1cc212d10cea62c972df3639ef4f5cc5df0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.12.1/grein-v0.12.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b911beacdf96591f0f6db56d565615112f2bb18ba30f5d00cbef5288b0626f64"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.12.1/grein-v0.12.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63f7a8d6e1705ff83260535f70e6d6c8e4478b77d3ac9078cdce1e9d457b1025"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
