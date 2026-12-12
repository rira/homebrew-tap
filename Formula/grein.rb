class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.9/grein-v0.13.9-aarch64-apple-darwin.tar.gz"
      sha256 "bab7011e3c041ec2ce24783d3b43443db3bcfffd9a4394d8ad0991150fe1e4c2"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.9/grein-v0.13.9-x86_64-apple-darwin.tar.gz"
      sha256 "4d4a12933a189eb9aaea30a68de9ea6df48a6716b981852a6e8bad65e8093ad6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.9/grein-v0.13.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "753b3f83ef5037db4d46471721775a193256c0e99cacce27d5da34f828848959"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.9/grein-v0.13.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b269a4d8cfa07a1a1ee9691424e00b7d3bdab69fbb2bc4c18c4e91e817bc0103"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
