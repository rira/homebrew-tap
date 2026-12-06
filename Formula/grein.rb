class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.3/grein-v0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "0b5b56891d355b14e887ad3f080d4281fcad82faddd0a4ed03690225061f8d70"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.3/grein-v0.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "b41aabece35678d9960cc4f18408b979b755ad4aba8fb948f980f7bf5268076e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.10.3/grein-v0.10.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40725217f1dcbf2484315d42c2cbef023bdd7f688cfc6adedaf9df07b53211b4"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.10.3/grein-v0.10.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45c66710d05e8ed6ff8d2e056c7569a4a504258428713241ac33e6717d67383c"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
