class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.2.1/grein-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "484fd0418f5b438f609bac33704db54cbcba11becc3a5e964c8273377d6cbf67"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.2.1/grein-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "8c7f79d0c50cd4778d2fb23b11ef6adc3b6ddfdf89840198a7e2d618decfa0fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.2.1/grein-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "296a345ed1ac974895ab5ba6e1ea879ab805185d9551ed7602fa6ce8021a878d"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.2.1/grein-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48105118396a999c477f92b47d110d4117068f400e193ea4e7899515fca6c1c3"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
