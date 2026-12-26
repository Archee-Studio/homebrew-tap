class Arc < Formula
  desc "Language for machines, and the command that checks and draws them"
  homepage "https://github.com/Archee-Studio/arc"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.1.0/arc-0.1.0-macos-arm64.tar.gz"
      sha256 "f3a3690cb5d1545e89904e8c00cc72c471795e9791f905c0d3860a530f57850d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.1.0/arc-0.1.0-linux-x86_64.tar.gz"
      sha256 "3fbcb07873f1a27807740a6024b74b31f49cbd23de47c45c90e78c034a24b8ce"
    end
    on_arm do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.1.0/arc-0.1.0-linux-arm64.tar.gz"
      sha256 "0d13fe76221d9c45048a7d45529dfd43574113e8f8ee6d716b7671708743b1b5"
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
