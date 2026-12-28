class Cadaver < Formula
  desc "Opens, changes and plots DWG and DXF drawings without a window"
  homepage "https://github.com/Archee-Studio/cadaver"
  version "0.0.4"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.4/cadaver-0.0.4-macos-arm64.tar.gz"
      sha256 "a87422011ed5d5df2a1ceaa722b60943777978a99bd2a5b14390b5c437919395"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.4/cadaver-0.0.4-linux-x86_64.tar.gz"
      sha256 "8d0b1e1ab6e6d2b0fba02654bc636d4cb77ca853e648a8d856475980fa72d317"
    end
    on_arm do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.4/cadaver-0.0.4-linux-arm64.tar.gz"
      sha256 "ca3c4f1d5ee19dda56ee746227d26d2cf269602e7497c02070b3610f8bd89905"
    end
  end

  def install
    bin.install "cadaver"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "VERSION"
  end

  test do
    assert_match "cadaver 0.0.4", shell_output("#{bin}/cadaver --version")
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
