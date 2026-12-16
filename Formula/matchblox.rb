# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.87.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.0/matchblox-darwin-arm64"
      sha256 "05733324e4ad761aaed1f0f41941ecd38f69df431b25ebc3c58910c592aa7ce6"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.0/matchblox-darwin-amd64"
      sha256 "d21154c38b0ecafa0703d681b566a50454af036b917f550e0248afe944f7724a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.0/matchblox-linux-arm64"
      sha256 "f52a93f7beff4c0b5121ed6062b481d8cde34655603aa44986e44b60d3e2cc8c"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.87.0/matchblox-linux-amd64"
      sha256 "a0f877744b5cd9b1c05d795a05b1947a62279af3c3579b3f9776daae762cfe13"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
