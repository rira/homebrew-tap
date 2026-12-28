class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.0/grein-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "051534e00e1aa505c37e08039c030e53b3db0908a13e818fcb0c806838b8b85c"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.0/grein-v0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "c0853d74199c61be1d5a15e7442cabdb2f986ffb096ee6e3fa6a85586ba1405c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.0/grein-v0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ee4a5ae734ea60fff80dc8ea0c41986934f03c56a7f6f6b109c8f01d3840738"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.0/grein-v0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bf87d55b86a8843448dc116cf471d57edea72888580d54d24710e9f959f1298"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
