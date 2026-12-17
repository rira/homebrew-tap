class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.15.0/grein-v0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "22411932a0695b1d40f42f53277ace3fa7f4408adeb36710b47650a7c2f7018b"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.15.0/grein-v0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "06670a6a8675f1f7ef98327990a60ba680d9b36d3db981d1567e1492c51c2dc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.15.0/grein-v0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9074f92d046a6ea1d6c558978248f8199485aa652bf0063f717a632345d543f"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.15.0/grein-v0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e9d8b1ddf51aa58d70743dc2c382960b16e1473f87c60c0e2da18000dbe7900"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
