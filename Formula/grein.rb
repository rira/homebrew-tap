class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.0/grein-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "120dd0e5912747d8bb4643320d552476ac87b608131202f341a9ef683b37c095"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.0/grein-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "a0c1169e755a3d751f47929a6bfb52328a9988139f1f9569ee2b7a46e54bceee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.0/grein-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f07db932e96ede7e2b9fd63e010ada28e1ce8ecfeb6ca0ca1b832c5775fb290"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.0/grein-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "659e4cc8947a269c1cc7bd141442842671bb43fce1a3efd6c9360e44dcd154cc"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
