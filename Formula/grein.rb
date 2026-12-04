class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.9.0/grein-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "3584b037dd8c8bbaf32573fd9894a0d49538045b0078fb82d53946d1a8f35c19"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.9.0/grein-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "03e2df6ca70fb08287dcceb510a1dcecaea6ee34cf416870b562d680b8ba6acd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.9.0/grein-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "184d5eef2acfbed6eca2b6a5a5cc5ce784eb49127841cf0792b8bf9c2b82b849"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.9.0/grein-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7082b318c8601902afdf948f10f322e184216222f0861d1c0dc44532287e68c6"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
