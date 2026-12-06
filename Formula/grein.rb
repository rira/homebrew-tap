class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.12.0/grein-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "fa34e212c00ce5f0214dcd2644ad01427e29ad8d8c732dd4b5493f30a800121b"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.12.0/grein-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "a6ab6d20cab20990c379cb20f551adb80a3300aa6bf70cb260d468f5a716f4b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.12.0/grein-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4671e8ad37039c21bf4c12363ec7fd4bf4f916b9e5cbf7c9bc554fed8ad64efe"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.12.0/grein-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12247789b27c8cf3e31400ffe825c8ea7fcc7a4ef7d9d9bbef6ee97cdae7188a"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
