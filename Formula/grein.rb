class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.5/grein-v0.13.5-aarch64-apple-darwin.tar.gz"
      sha256 "9951faf0b919f3cfdbe7d9261092ed75249e3c938b2e5232d1006dcba6d09b58"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.5/grein-v0.13.5-x86_64-apple-darwin.tar.gz"
      sha256 "194c587853438548dfe390f3f4a24f1792844f6e9dcf7d6c6e70375ffebe6217"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.5/grein-v0.13.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da05199364026cec29885610fd85c42e077860a64ef042266f28de371cb990de"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.5/grein-v0.13.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b7dc4efc6c2013a34e908f8739a2fbc0a4b03042cadc3420cd366a69ca1b85f"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
