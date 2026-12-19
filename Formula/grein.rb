class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.20.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.1/grein-v0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "74147aaeb0ea1ec3dad7d5825ba41f3f568859898410e9c05355e5a4f0b5b900"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.1/grein-v0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "01538228a16b13529591fc281a99ac63d9017676f26e270347550f352465e910"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.20.1/grein-v0.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57d1d358580e158c95d51ff204fa2a811d93b4ab69eaf8b7d9eeeafc2bdc3939"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.20.1/grein-v0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16ed7e35324ea52e50368acf94ca371366df0d43c8ef3f6d20a2ad040f8a2f8c"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
