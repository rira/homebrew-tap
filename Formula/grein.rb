class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.14.2/grein-v0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "d580c745877558966a412cc98554cbd689539051ce12989a0fe35c19580317e6"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.14.2/grein-v0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "f8cb248c5456f29a9cd49b9d3bfbd38385dbb7efa76a99984a26572b85cbdd3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.14.2/grein-v0.14.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e2f8dad2774680e6d97f0637a9ec3b961b293ac9ba9946e2d76c321211b6632"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.14.2/grein-v0.14.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2e1cc042e6bafe81439601f4cc5baed8eedf8f6027f92b889d76347f02c154b"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
