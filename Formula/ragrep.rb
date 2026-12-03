class Ragrep < Formula
  desc "Hybrid-retrieval engine over named knowledge indexes"
  homepage "https://ragrep.cc"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fntune/ragrep/releases/download/v0.1.1/ragrep-aarch64-apple-darwin.tar.gz"
      sha256 "b335e77e2d392946b10197ce32b3372ea5f6c640ec73e89dc8ac475d9471375f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fntune/ragrep/releases/download/v0.1.1/ragrep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bcb5d24a3ee6c771683196950cec51644443dd343562582a12c1719aa1eabf9"
    end

    on_intel do
      url "https://github.com/fntune/ragrep/releases/download/v0.1.1/ragrep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db402dcc96e772d32a049db6c5fc2d01bf2bf10390b8ba9a0bcab49fc4296207"
    end
  end

  def install
    bin.install "ragrep"
    pkgshare.install "plugins"
  end

  test do
    assert_match "ragrep #{version}", shell_output("#{bin}/ragrep --version")
    assert_path_exists pkgshare/"plugins"
  end
end
