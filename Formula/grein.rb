class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.19.0/grein-v0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "31194af2ccdd13b9dfbe5f7e382b2717cb93f4e9644537ab5b1c561f950a0798"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.19.0/grein-v0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "766e5114b6194ec102b442aefe4a940f2883f0fba85a411cbba9b8fb79b56aaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.19.0/grein-v0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cef5f4f5ac74bfbd39f204a99625bc87bee69a92a2356ca85aec79eeb810823d"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.19.0/grein-v0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12bbef51ee782067d6a79e84f029b8c56ce3288c20bca1b30d18efcf6ddc654f"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
