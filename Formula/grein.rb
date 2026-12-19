class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.18.0/grein-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "7472afb57acf3a753c591a0545e10c3f376a3a2da5193feba1db982bb539ee71"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.18.0/grein-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "884274f568d363da0e7fae6fff541fa41509e2f0b8ca18279825a277b7902e9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.18.0/grein-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4879a052710771e7efd021e740cee5a48e493567b0b687a1f80c813f2b5fc8d2"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.18.0/grein-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "950e8cfb2ae437798de456fa1e8dc3193645209cf43d1be861cc5cd368fa4aec"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
