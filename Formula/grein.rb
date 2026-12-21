class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.20.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.5/grein-v0.20.5-aarch64-apple-darwin.tar.gz"
      sha256 "35bc8bfa1f37465762d325136c28e2ae7486ff0bbd42583035245db400b71b33"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.5/grein-v0.20.5-x86_64-apple-darwin.tar.gz"
      sha256 "4205d0d832acbadc6e599e131df00ef632daaf6e9c1336b8ecda9c0f22bac9b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.5/grein-v0.20.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17bb31a5ca1001ca7714f350bad681c652f341814054e9e0f9495f2158a2f72a"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.5/grein-v0.20.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "200c5263471e776b24212950c37b9ccede0e3bcdce0f8533aebf8ae7965ab8c2"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
