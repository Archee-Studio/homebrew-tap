class Cadaver < Formula
  desc "Opens, changes and plots DWG and DXF drawings without a window"
  homepage "https://github.com/Archee-Studio/cadaver"
  version "0.0.3"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.3/cadaver-0.0.3-macos-arm64.tar.gz"
      sha256 "c5cd735244d70f035b2a8dc4dbb140d0b8328fd896d71bd37f8f549a9fe6bf55"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.3/cadaver-0.0.3-linux-x86_64.tar.gz"
      sha256 "59e9fe43a0e8d30b0b4108528d696775aeeb626bc753512147ee32481bd856d9"
    end
    on_arm do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.3/cadaver-0.0.3-linux-arm64.tar.gz"
      sha256 "eeff0ae40eef7c6fe94019ee3212d9236fcc3cab15fd7c15e4a8ac04a13bcb45"
    end
  end

  def install
    bin.install "cadaver"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "VERSION"
  end

  test do
    assert_match "cadaver 0.0.3", shell_output("#{bin}/cadaver --version")
    (testpath/"in.dxf").write <<~DXF
      0
      SECTION
      2
      ENTITIES
      0
      LINE
      8
      0
      10
      0
      20
      0
      11
      10
      21
      5
      0
      ENDSEC
      0
      EOF
    DXF
    system bin/"cadaver", "convert", testpath/"in.dxf", testpath/"out.dwg", "dwg-ac32"
    assert_match '"entity_count":1', shell_output("#{bin}/cadaver parity #{testpath}/out.dwg")
  end
end
