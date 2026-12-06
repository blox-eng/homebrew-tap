# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.77.0. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.77.0/matchblox-darwin-arm64"
      sha256 "0d06dd5e63d33b961e05238e811a7cf2ebef568ff6b6cebded7bcf62da1da0cf"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.77.0/matchblox-darwin-amd64"
      sha256 "ea3beca397e7c22394acd750f83dab1d779c547905ea38a07b6afdedf7f4b3aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.77.0/matchblox-linux-arm64"
      sha256 "09e62fa2686ef300fc6b0aed147cd91e1572722078555f15f6cf40decbfd96b2"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.77.0/matchblox-linux-amd64"
      sha256 "f54e6f756f77bd3c8cb7e6d9cf29e2d61749f3a253882ab78c732d5af0626c2f"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
