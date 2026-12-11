class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.7/grein-v0.13.7-aarch64-apple-darwin.tar.gz"
      sha256 "b9d36f2c2500fc72efdf3cd0a7ffde674e3d7fb110f478c75ca88130aab2f9fb"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.7/grein-v0.13.7-x86_64-apple-darwin.tar.gz"
      sha256 "e3161156dc9eb23ec2babf8cf84415ec680b134f62dc1fef26c2bfeb61345fed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.7/grein-v0.13.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e74625a0615df953d0abaac44d35aee8dee68c140e850418c1b98646484390ba"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.7/grein-v0.13.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6f55f08a882ff1298767343e48ed89df31316e56c4513c8c369b38d3f3e88e9"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
