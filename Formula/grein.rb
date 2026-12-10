class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.4/grein-v0.13.4-aarch64-apple-darwin.tar.gz"
      sha256 "48760c0afa798fb558901e1a866b0285992e30333f54c3791f538ead3385458b"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.4/grein-v0.13.4-x86_64-apple-darwin.tar.gz"
      sha256 "01b70b72a89cfac9d545b94b1df39f713ab54bd268991d0e6d053de0a969324d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.4/grein-v0.13.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "929e8f26ccbc6ad070bdd44b12232bc5f98094e41dbb07faf7e32a0bdc1e9be0"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.4/grein-v0.13.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5baf6cbe11ea6c3e82eaa075cd18a85ddef40492ad3186977328193ada0c3c08"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
