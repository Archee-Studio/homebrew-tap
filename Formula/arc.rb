class Arc < Formula
  desc "Language for machines, and the command that checks and draws them"
  homepage "https://github.com/Archee-Studio/arc"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archee-Studio/arc/releases/download/v0.2.0/arc-0.2.0-macos-arm64.tar.gz"
      sha256 "470b86787bbb4696a30b8b6c5216b1d28cac5b8977dd15791e5b7aaf385eb290"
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
    if OS.mac?
      system bin/"arc", "new", "demo"
      system bin/"arc", "check", "demo"
      (testpath/"plate.arcl").write <<~ARCL
        use std.mcad.shape.{cylinder}
        use std.paper.{Paper, View}

        pub part Plate() {
            name = "Plate"
            material = "P245GH"
            disc = cylinder(d: 100 mm, length: 10 mm)
            paper = Paper { size: "A4", standard: "ISO", views: [View { from: "front" }] }
        }
      ARCL
      system bin/"arc", "build", "plate.arcl", "--emit", "step,pdf", "-o", "out"
      assert_path_exists testpath/"out/plate.pdf"
      assert_path_exists testpath/"out/plate.step"
    else
      system bin/"arc", "init", "plate", "demo"
      assert_match "pass:", shell_output("#{bin}/arc verify demo/plate.arcl")
    end
  end
end
