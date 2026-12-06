class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.2/grein-v0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "8e9fa1eb55a4124682364b4aed57d0ac1c8e204f79848e0d78247246ebab433a"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.2/grein-v0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "ecb68b7df07f87d518d842b88f4c6c7f444dd04edc38d443eefe4b3683bb0524"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.2/grein-v0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "005239a3d6c93cf443e80b491b5339df5e62bcf14ec7f50344fea1eb0611a5c8"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.2/grein-v0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "519d76a64adbd322730509a4166071dfbf72acba14c2f35c8959fea8abbd84b8"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
