class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.8.0/grein-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "224a3dab439164c78e0f4a9a49c828e39bf30acb34d101002f5640b783313bae"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.8.0/grein-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "a3d9b82d62c1319d4a32d6e12381e55978faf1fe8636906fca85631046a29e6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.8.0/grein-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7aa4e253fc03c2c7b81b3f5e0c7b9dfa0bad1830fc8bf7f4c3b63e9a204491a2"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.8.0/grein-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16a6073c3a65269ec7adb4d475c70e75a106c7969c7c1d9520303b37e52151d3"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
