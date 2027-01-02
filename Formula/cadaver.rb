class Cadaver < Formula
  desc "Opens, changes and plots DWG and DXF drawings without a window"
  homepage "https://github.com/Archee-Studio/cadaver"
  version "0.0.5"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.5/cadaver-0.0.5-macos-arm64.tar.gz"
      sha256 "690cd721ff4e5d850e6b062402d90862ceb49c483e49e210832b31b8d5a47940"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.5/cadaver-0.0.5-linux-x86_64.tar.gz"
      sha256 "d2d8308b9b030f6194444f9be6805e8ae45452a1031bfb94d34d3865c98c44fd"
    end
    on_arm do
      url "https://github.com/Archee-Studio/cadaver/releases/download/v0.0.5/cadaver-0.0.5-linux-arm64.tar.gz"
      sha256 "ea470dce391c047cf3ddf4e4a7dabe67f4abea7ecdf69266e393d22d34f00942"
    end
  end

  def install
    bin.install "cadaver"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md", "VERSION"
  end

  test do
    assert_match "cadaver 0.0.5", shell_output("#{bin}/cadaver --version")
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
