class Cadaver < Formula
  desc "Opens, changes and plots DWG and DXF drawings without a window"
  homepage "https://github.com/Archee-Studio/cadaver"
  version "0.0.2"
  license "MPL-2.0"

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.2/cadaver-0.0.2-linux-x86_64.tar.gz"
      sha256 "a1e05783e7f6d0275e47f2f41d2dfeaf0b1e39f5e1f2f8b67289f2062a616141"
    end
  end

  def install
    bin.install "cadaver"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "VERSION"
  end

  test do
    assert_match "cadaver 0.0.2", shell_output("#{bin}/cadaver --version")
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
