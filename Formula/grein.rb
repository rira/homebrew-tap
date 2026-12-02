class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.3.0/grein-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "a8ebff287b3cc28b3b54e2fe5d127d993976f85a4c446f43bfdd86734f7fd4c7"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.3.0/grein-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "843892586c0002aeb175af8be017a7ca2596114e2ecaa8ceff830d00227b1bb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.3.0/grein-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac55d68ee9e810318b9bf3492695b70c8cbfada48b6b21adcfa4ff936f69be62"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.3.0/grein-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6989c87c687cc77ffed9392720cbf85e18f1589eb809221baf8a39b3544c882e"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
