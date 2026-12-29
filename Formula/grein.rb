class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.25.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.3/grein-v0.25.3-aarch64-apple-darwin.tar.gz"
      sha256 "b87441b7ca7a6757c31f105a9003158337788d11462025b5d305d11cecc067fe"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.3/grein-v0.25.3-x86_64-apple-darwin.tar.gz"
      sha256 "590b1e9d9e4ee659149d195a3662f2858bab0c9ee626b419ac8a4bacda1d7f55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.3/grein-v0.25.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e617fe8292970bbcd498b761e8e1929c5ec471606a6766a0ba8ead2b929395e1"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.3/grein-v0.25.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e6b3007a7651317fc981012138a257b0e735f3fe091e3c94d990cb5436fbb28"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
