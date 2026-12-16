class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.14.1/grein-v0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "f0b9f4395acb787cd2287972ee0e1e0e28b54a6ad4af528f275093d68bac3b70"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.14.1/grein-v0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "f3b7e20825375834a4ae130c38bf2eba217d471aa8ac32edc009e55c460ca227"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.14.1/grein-v0.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbe18f151d25f3d1f4c8d7cae150a26bd1b760604dcbe2e7701e32458317160f"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.14.1/grein-v0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9077c37526431c3976018de796c64a48ae1f652efce75a925857ab680dafaa1"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
