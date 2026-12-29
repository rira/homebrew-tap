class Grein < Formula
  desc "Terminal workspace for branching AI sessions, git worktrees, and shells"
  homepage "https://github.com/rira/grein"
  version "0.25.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.2/grein-v0.25.2-aarch64-apple-darwin.tar.gz"
      sha256 "c402237303d99513315834725be75fbd1e0256398b02080c386f587fc6e256c4"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.2/grein-v0.25.2-x86_64-apple-darwin.tar.gz"
      sha256 "9936318b2b32c43f2b7e8d1089f6c208a31d76eaeabc62cea2be348159a9d39d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rira/grein/releases/download/v0.25.2/grein-v0.25.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "238e2619d9177856accbb8469ca1cee5a9330ffe9d8a79d7877174d0ad3ecdc7"
    end

    on_intel do
      url "https://github.com/rira/grein/releases/download/v0.25.2/grein-v0.25.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5706b6972ce9e240871c36dc884a2acb37cab8b7ab7bd0cfe88b4435344e6b78"
    end
  end

  def install
    bin.install "grein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grein --version")
  end
end
