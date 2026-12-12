class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.8/grein-v0.13.8-aarch64-apple-darwin.tar.gz"
      sha256 "4dbddec495715016005102cbb857970aec6a4bd927f34945dd54de1d5ad1dee4"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.8/grein-v0.13.8-x86_64-apple-darwin.tar.gz"
      sha256 "17e62790308424b5c3593010180568947e348d4efc9f37329eddbb5e0a43ce08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.8/grein-v0.13.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bffbb6126f8b5351f0756e962a554bd0bf8aee362482d38d7754bd11f50373d5"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.8/grein-v0.13.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "842c4e973477fe110ca089ea5bd977e12fea25c14abbb92b951baa9896450808"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
