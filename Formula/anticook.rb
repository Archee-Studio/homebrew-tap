class Anticook < Formula
  desc "Runs Claude Code, Codex and Antigravity on the account that goes stale first"
  homepage "https://github.com/Archee-Studio/anticook"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.1/anticook-0.1.1-macos-arm64.tar.gz"
      sha256 "a14191982c9eb59ccaaa34a86bb9f46e3fdd24ec1bbf75a984e8935754f1fbd4"
    end
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.1/anticook-0.1.1-macos-x86_64.tar.gz"
      sha256 "77a6146fad15cc159f25124d366d63036dd83a038c31e3d4d624bd512870b0a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.1/anticook-0.1.1-linux-x86_64.tar.gz"
      sha256 "969a543895bcc509656c36f49f081ea6c6039cbf0e3aaaaacdaa134372223edf"
    end
    on_arm do
      url "https://github.com/Archee-Studio/anticook/releases/download/v0.1.1/anticook-0.1.1-linux-arm64.tar.gz"
      sha256 "e05f8296b442ad83c3fda500f34aa42e8804b3cbbd1656249f260c996fcd3c96"
    end
  end

  conflicts_with "cookcli", because: "both install a `cook` command"

  def install
    bin.install "cook"
  end

  test do
    assert_match "cook 0.1.1", shell_output("#{bin}/cook --version")
  end
end
