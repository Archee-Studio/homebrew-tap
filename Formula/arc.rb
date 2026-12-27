class Arc < Formula
  desc "Language for machines, and the command that checks and draws them"
  homepage "https://github.com/Archee-Studio/arc"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.1.1/arc-0.1.1-macos-arm64.tar.gz"
      sha256 "c5de93c2da266d26a46d843a7ea38dccc1ce641412e4fbb3e4daa6a5c69d3aef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.1.1/arc-0.1.1-linux-x86_64.tar.gz"
      sha256 "96760011ab3ece4a123f13fa50c40171df595b57a8b457eb39ceed78225449c5"
    end
    on_arm do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.1.1/arc-0.1.1-linux-arm64.tar.gz"
      sha256 "a752064132f4806d703ca01a531230ecbfa379ed3d5bdf4bf20219806da758c9"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    system bin/"arc", "init", "plate", "demo"
    assert_match "pass:", shell_output("#{bin}/arc verify demo/plate.arcl")
  end
end
