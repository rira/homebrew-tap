class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.16.0/grein-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "d3a8d692c925da81ca7c331c67ffd421d26636bfd2c77c34e09c85309adbf4c1"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.16.0/grein-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "cdf3b042a05e27b07d2e6ddb54fb7a69d7791686d9a16d41d3a2e8a11196bc1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.16.0/grein-v0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c226f35aded907d8c0feae6738fa67b3cfcc85264bc3a1d69676b51bead1d8c9"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.16.0/grein-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9af21f45dfc2651123e284e4c98f8e562fc0ae78e99a8c3cb45c68f68d2ef980"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
