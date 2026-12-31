class Anticook < Formula
  desc "Runs Claude Code, Codex and Antigravity on the account that goes stale first"
  homepage "https://github.com/Archee-Studio/anticook"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.2.1/anticook-0.2.1-macos-arm64.tar.gz"
      sha256 "34297d74e8876e994ff88c4652f21b86d29792068fe5a8c8b9844bc2f6756468"
    end
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.2.1/anticook-0.2.1-macos-x86_64.tar.gz"
      sha256 "d622be229b21c39fb415cdcbdeb3260c3a9859f0598d1db270f35c4b91c57f9e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.2.1/anticook-0.2.1-linux-x86_64.tar.gz"
      sha256 "3bed729864b13cbb0cf45abbe3b963257daf72dccc877405b9a89ee189b0f2ab"
    end
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.2.1/anticook-0.2.1-linux-arm64.tar.gz"
      sha256 "1275f2217b53c00ecb54794ddd755266fe352875d7e5680be6d5d4b7a6302773"
    end
  end

  conflicts_with "cookcli", because: "both install a `cook` command"

  def install
    bin.install "cook"
  end

  test do
    assert_match "cook 0.2.1", shell_output("#{bin}/cook --version")
  end
end
