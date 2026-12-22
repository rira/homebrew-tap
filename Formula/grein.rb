class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.20.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.6/grein-v0.20.6-aarch64-apple-darwin.tar.gz"
      sha256 "d1053db61cb4622ad801d4f7452bac32f6552e5451982859d7f6050f22eb7ac7"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.6/grein-v0.20.6-x86_64-apple-darwin.tar.gz"
      sha256 "0696c44826466c7deb658d29e49f3a034c7989822c1fba83d845e13f565cf35d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.6/grein-v0.20.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff65840e584beba6d0ddea200d50051ca12694b7cf67d1ecf241fe9a0f5f0cbb"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.6/grein-v0.20.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f7a7ef3c3161ddcf15f3e6ff14551d9c68cc534106ea576a497979ec7f123df"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
