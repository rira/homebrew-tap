class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.1/grein-v0.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "73e058adadb1ae5c521c104f1e2ec28da3b5383430dfdfe87900e3e5ea9305d6"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.1/grein-v0.13.1-x86_64-apple-darwin.tar.gz"
      sha256 "57794da3291da4949ed7fb4e5d5155892b1f00711a5c92b9bda0c5f0c59d84cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.1/grein-v0.13.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3bd6b43f4529b6403cc3559f3a80fe0e912da4922d8c79e698919149e61983c"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.1/grein-v0.13.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bd929313390f5f2b4795cdb3a95249872be05ce7dd0d8d0e76621108a553ea5"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
