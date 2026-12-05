class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.0/grein-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "80d95d7abb5f5d443af30e7d4c31d47a49c8436d96a06fbed24f9df7602ee586"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.0/grein-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "738c3f3ef8cd135fcca22df552fdf78b0e1a6ddec3c485719260103c6c88b75a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.0/grein-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d34d2e4706b79c20fe4a569fcc92775de05f9363cc3bceb5c8f287ed0e7df5d9"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.0/grein-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b25c814e0f8b00b92d2870197fe4538f4a4c79232f589b05fbd5bb166c069f56"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
