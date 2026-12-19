class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.17.0/grein-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b797021d72a64ca7dc87877cbaeca08fd98478dc626d315e95f6dac2735ded8"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.17.0/grein-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "2910fd239f109f5b6a6fc863de79c06dfdda3474481a5a73b4d4235942abdcb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.17.0/grein-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "590282db0bc97055d03fd9e3b4f360ba639e8572405bfe29bdd81f6b6232c340"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.17.0/grein-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2abe8f1792e58737818a0b3f0b8776611b39b890bf6a3746af4fd79b607c28f0"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
