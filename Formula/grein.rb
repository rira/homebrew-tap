class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.6.0/grein-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "fe067144d72f53ae68fc83f8bfa0c64ab6138e750c97e2ac48374362f38124ee"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.6.0/grein-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "b29fdc1fb5f1051d8441f8165a04f62af4e1ce41383e881f34165f07313f8501"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.6.0/grein-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "661a0bb964d3d85b81e58773e6fc566f400194e386d88eb6f02e338946e57bf0"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.6.0/grein-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5b6cb29652142af24f26fae8eca136007d24ba8c036f2cf39e5b5a7d9061111"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
