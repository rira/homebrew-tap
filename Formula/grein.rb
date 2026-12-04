class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.9.1/grein-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "4fb32e430d4c045a1ba75be900c45341ab62b62bd12b85ec9419107df9a52dbb"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.9.1/grein-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "1655e3b7fae7bc7023b16775a12857ed2fd1e4b9522e934387039e3ad1cc8f34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.9.1/grein-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37c66654ac2e52c334927766273ea02587bd85aacecfbc0f8d7d6b102bc03722"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.9.1/grein-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8401bc283c3188c344244b627d1a9065d27513dddd41dc3cf01036bd004fa392"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
