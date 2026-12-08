# Written by .github/scripts/packages.sh in blox-eng/matchblox for v0.79.4. Do not edit:
# the next release writes it again.
class Matchblox < Formula
  desc "One terminal console for every AI coding agent you run"
  homepage "https://matchblox.com"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.4/matchblox-darwin-arm64"
      sha256 "bc38c139284f86d3fbfe5a1800ca6a30c226342ab404bb36bd80af1ac724b14c"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.4/matchblox-darwin-amd64"
      sha256 "75c037d92a14c3917e5de9422709a0c2cc7ef22182218c1fb3b8096e30a02c97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.4/matchblox-linux-arm64"
      sha256 "8763fc3cada299600175b8a821527733a13820e88d841408dccbe8dc4b79026c"
    end
    on_intel do
      url "https://github.com/blox-eng/matchblox/releases/download/v0.79.4/matchblox-linux-amd64"
      sha256 "d6b1501032df4e48c4664528698f43992c3856305d1aa250915df608b26575e2"
    end
  end

  def install
    bin.install Dir["matchblox-*"].first => "matchblox"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/matchblox version").strip
  end
end
