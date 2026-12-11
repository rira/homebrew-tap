class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.6/grein-v0.13.6-aarch64-apple-darwin.tar.gz"
      sha256 "e04884bea1b0b2bb109053b6436eafc86352bdacdfa37ebe4724378f55bf3451"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.6/grein-v0.13.6-x86_64-apple-darwin.tar.gz"
      sha256 "bf6fe1bb3c9dfadd3d2fdf13e6e84ee89a3ee7d9da92f99d5d6c71b6e8095b98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.6/grein-v0.13.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14995fe1576d18523259c51b3d049adda2e601feb0a8b9040498d4b04bc1a4bd"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.6/grein-v0.13.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e78020711646f112dedf58f4d85aac8128c6d406870c28ac18d2ae881f66fadd"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
