class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.20.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.3/grein-v0.20.3-aarch64-apple-darwin.tar.gz"
      sha256 "69cfb34a7f45be0a8adfdd98ea231a03de41b0f48beec84198d020979cd56662"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.3/grein-v0.20.3-x86_64-apple-darwin.tar.gz"
      sha256 "760e0a0f56ee004f1676f022be381f75cac72387a923b24909874cdeaacf1858"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.3/grein-v0.20.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e304212ac72f810beb584f23850e31d01899ce076eb01773ff4cab8ca641b68"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.3/grein-v0.20.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6fd46c585dff6b7fcfbd7a68ed871998b71554e9f5af0e48d2f1b531b198a6a"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
