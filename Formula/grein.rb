class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.2/grein-v0.13.2-aarch64-apple-darwin.tar.gz"
      sha256 "97ddd2e3a1e580b8cd50f27888e1e06041cceec190b23ec2c5b8c8f3a8d1f6d0"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.2/grein-v0.13.2-x86_64-apple-darwin.tar.gz"
      sha256 "5157f9ebc5d4a915c3abea4a7307d1eeb66cc69fbe625308499b70376b4a80f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.2/grein-v0.13.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1c6b9a8a6d74db98698482487f44be7e51c51fdf987cfcc06a28d49bb41b084"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.2/grein-v0.13.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2dc737017fc3700447c77df657e89ac53bce9edabcb781ac373830a7b44139d3"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
