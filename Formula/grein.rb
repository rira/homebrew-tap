class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.13.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.10/grein-v0.13.10-aarch64-apple-darwin.tar.gz"
      sha256 "d897519b21e691ee40b3fc2ba367b938843e4f0c900317a30cef196bef719d6e"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.10/grein-v0.13.10-x86_64-apple-darwin.tar.gz"
      sha256 "47ef8fe3cead125b62d7aa4201c4de76219f547fae497c0cdb83142167caac9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.13.10/grein-v0.13.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fd9d6503af62ff1e6deb65f5e3db707dc238a62b8ae26b497da8aae09e69f0a"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.13.10/grein-v0.13.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69d98d3050ec6e520d658d3d228ed5ca65d947289992f61300b9003d5ba04298"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
