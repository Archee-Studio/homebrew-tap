class Anticook < Formula
  desc "Runs Claude Code, Codex and Antigravity on the account that goes stale first"
  homepage "https://github.com/Archee-Studio/anticook"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.0/anticook-0.1.0-macos-arm64.tar.gz"
      sha256 "22dae59e9eeb360adfe22e1af1a35bf6a8051a3d7c84d2ff281408a057643163"
    end
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.0/anticook-0.1.0-macos-x86_64.tar.gz"
      sha256 "e7bdff716084bd0e43f57efa3bc55a5f6b5f71853cf2090ddb5dc948917ad519"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.0/anticook-0.1.0-linux-x86_64.tar.gz"
      sha256 "c475c5c43088cc5dea907765ddbb7cb1519dcabc6c04dfef898319417c5dc631"
    end
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.0/anticook-0.1.0-linux-arm64.tar.gz"
      sha256 "c9f6d5f9cc5c924d9bf5b8f2bbac15c521eac96ba854fac2636d4467f57bc37c"
    end
  end

  conflicts_with "cookcli", because: "both install a `cook` command"

  def install
    bin.install "cook"
  end

  test do
    assert_match "cook 0.1.0", shell_output("#{bin}/cook --version")
  end
end
