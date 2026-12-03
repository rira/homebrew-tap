class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.5.0/grein-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "666b254fff3bae9bb0b4bfd948def92c396b9428611b48aaee0527eea6252923"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.5.0/grein-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "54181eb68e38de911fa5d584c63f04d877e03858d0735ec2fef5eb9c3a72fab8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.5.0/grein-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "816fe828acc24c1dc9972c8f057649ddc981692a84e031d1532d8e11dfd5dec2"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.5.0/grein-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3921ad9ae469b65224016ec948eac137d0f7c71a43371c057f0d490b46af2f8e"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
