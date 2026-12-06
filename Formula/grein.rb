class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.11.0/grein-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "e2ed555f34e3810de4206b95055552e4c0678a04624f8d52762acaaf0d9e9c58"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.11.0/grein-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "15749e96173455cc6dd8d6d033944e872f8cbd94650f1e95a540f34a97d19774"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.11.0/grein-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c16a0e7e3d005f156ca4c12a4eb775da055b53b143912684f7840e2f19f7b9e"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.11.0/grein-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99907ae4ff56e219f2ac2808ef3886c2a0b32645952feba1ba723d7b4f8c8fe3"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
