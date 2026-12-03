class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.4.0/grein-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "310b0780df714574bf5b6fc0c289687d18aa1b8fed8e2ba6921f8b95183a83b8"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.4.0/grein-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "909328ec804ca6ab0c063392aee1aeb84128806a6346102aa15e3f645902b649"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.4.0/grein-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2db9df6fafde3cc0669b2312c19b94edc4e23526f797eb73105c8023db9fda2c"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.4.0/grein-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5306c841026d27e7ba61967a50b5222ffa7a7b210f11ad29a2a54bf09c626e60"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
