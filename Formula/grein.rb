class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.3/grein-v0.13.3-aarch64-apple-darwin.tar.gz"
      sha256 "eb629058c55d92205d99eec0ec0fdea636a7213353fbe2b6280894ea49d6573e"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.3/grein-v0.13.3-x86_64-apple-darwin.tar.gz"
      sha256 "cbb47e75df2f3d31f67745289d540063418cce3252e9515fabb33c7b53d2ef0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.3/grein-v0.13.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f6e06a42804226901df06a0aaf0cd4836c481f09e001626301264e699e6657f"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.3/grein-v0.13.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa74a8f0976c12c22d16d0c3b0fb2fae870296f437d57c891944c7705af7047f"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
