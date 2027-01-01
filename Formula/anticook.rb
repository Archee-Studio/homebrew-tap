class Anticook < Formula
  desc "Runs Claude Code, Codex and Antigravity on the account that goes stale first"
  homepage "https://github.com/Archee-Studio/anticook"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.3.0/anticook-0.3.0-macos-arm64.tar.gz"
      sha256 "ecc40f26fd68587cf15ddcdd9d8bc521aa73fde6634643664655affb6f23bc70"
    end
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.3.0/anticook-0.3.0-macos-x86_64.tar.gz"
      sha256 "c2a5269cf70bef58deaecfc7a7457384fef2a835491d7bc36312962197620fdf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.3.0/anticook-0.3.0-linux-x86_64.tar.gz"
      sha256 "ff3c36e7f4bb55b163d6e49fce18cffbc8971f4ad10d60b2b514ee6c8e0b521a"
    end
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.3.0/anticook-0.3.0-linux-arm64.tar.gz"
      sha256 "9a1f8cd1da441da6688bbf7cb29799b2d1d699ce9390ac1223f1834da5ae1257"
    end
  end

  conflicts_with "cookcli", because: "both install a `cook` command"

  def install
    bin.install "cook"
  end

  test do
    assert_match "cook 0.3.0", shell_output("#{bin}/cook --version")
  end
end
