class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.25.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.1/grein-v0.25.1-aarch64-apple-darwin.tar.gz"
      sha256 "ce1e1021c9a5e673f2992e2510b5a012d8b34f6c07ccfef2f38771c8d35f0612"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.1/grein-v0.25.1-x86_64-apple-darwin.tar.gz"
      sha256 "9b780aa4b177afdf0a29b88e411ea5dce303d23bf1b215f9af9f5f7bab4cd5b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.1/grein-v0.25.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68a9db6342d232890fe051700d98d6935c9427771436c43e5728f8dca1a7619d"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.1/grein-v0.25.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60c9f2255b32984d86a755967a16f84ae708c25b50878d3e81848c5cc7cc0a56"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
