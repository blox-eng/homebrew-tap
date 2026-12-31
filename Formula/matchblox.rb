# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.97.1. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.1/matchblox-darwin-arm64"
      sha256 "81bcf3bccf714da451d2386a531ac67920f26116a3280d89d3a43c4b1a5883c4"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.1/matchblox-darwin-amd64"
      sha256 "59e19a8438d11df00245d0a234c94ebc99897cebd3ab5c77492990301b6ba026"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.1/matchblox-linux-arm64"
      sha256 "d78b85eed8cb74b7c3a3f5ff73afa8ec7be75d02c3f6c2ae06c93ce7d1e7ad9e"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.97.1/matchblox-linux-amd64"
      sha256 "d506306ef152da4c14025871ae4ee4b911647c591b3f80064f514e5089f9c29d"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
