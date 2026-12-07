class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.0/grein-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "9bebcfea0a771071d1f141f5bc4f62024924047532723f7a90465afab200fb9c"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.0/grein-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "19c3c6a530d18be7880bacf618057d56d536ee135eb37727f78fbd2cea687866"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.0/grein-v0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d13bc5ebb10f6e7f81c19346ba0fe3c6c9ac35fe0aa25bd07fc50f124461e618"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.0/grein-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a9f22f07cd10c1661d9422cc1b1f6532635143b769069380757b49154f6f386"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
