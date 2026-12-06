class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.1/grein-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "63b4cc1e10121561fa52e19157c7b425996e8e1b0fc02ad5f3b6a4c4b81915c6"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.1/grein-v0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "2fafe89343e1c02cd3c544f6c1361b39fe6230c6fb6dce680141bc1a5d6b6b36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.1/grein-v0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac822d68931d8db4335935abb33d86b4c4379e83b32bd82aac6cec880ca3b0cd"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.1/grein-v0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "176ca03f807b4797b830a5c3e5203312ee85819f022ac32433e4fd6633cfecfa"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
