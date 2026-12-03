class Ragrep < Formula
  desc "Hybrid-retrieval engine over named knowledge indexes"
  homepage "https://ragrep.cc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fntune/ragrep/releases/download/v0.1.2/ragrep-aarch64-apple-darwin.tar.gz"
      sha256 "4fca8741d33be2a73157972ea528a1fcda6c304000263cf7978448798760b699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fntune/ragrep/releases/download/v0.1.2/ragrep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6637253c17d04c17d1ca883fc9cd48c3b3d61f6242b677d78752df28ac5d73c4"
    end

    on_intel do
      url "https://github.com/fntune/ragrep/releases/download/v0.1.2/ragrep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c898d59e667d248503c0144724bb2dea8b74d3b4151cef74f34fae8e82e12626"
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
